import AVFoundation
import MediaPlayer
import Observation
import SwiftUI
import UIKit

enum PlaybackStatus: Equatable {
    case idle
    case loading
    case playing
    case paused
    case failed(String)

    var isPlaying: Bool { self == .playing }
}

/// Single source of truth for audio playback, lock screen / Control Center metadata and
/// remote commands. Streams are plain MP3 over HTTPS; AVPlayer handles the connection.
@MainActor
@Observable
final class RadioPlayer {
    private(set) var status: PlaybackStatus = .idle
    private(set) var current: Station?
    private(set) var nowTitle = ""
    private(set) var nowArtist = ""
    private(set) var coverURL: URL?

    var volume: Double = 0.85 {
        didSet { player.volume = Float(volume) }
    }

    var favorites: FavoritesStore?

    private(set) var sleepTimerEndsAt: Date?
    private var sleepTask: Task<Void, Never>?

    private let player = AVPlayer()
    private var monitorTask: Task<Void, Never>?
    private var metadataTask: Task<Void, Never>?
    private var interruptionTask: Task<Void, Never>?
    private var resumptionTask: Task<Void, Never>?

    var isPlaying: Bool { status.isPlaying }
    var isBusy: Bool { status == .loading }

    var isFavorite: Bool {
        guard let current, let favorites else { return false }
        return favorites.contains(current)
    }

    init() {
        player.volume = Float(volume)
        player.automaticallyWaitsToMinimizeStalling = true
        configureRemoteCommands()
        observeInterruptions()
    }

    // MARK: - Transport

    func play(_ station: Station) {
        if current?.id == station.id {
            toggle()
            return
        }
        AudioSessionController.activate()
        let item = AVPlayerItem(url: station.streamURL)
        item.preferredForwardBufferDuration = 4
        player.replaceCurrentItem(with: item)
        player.volume = Float(volume)
        current = station
        nowTitle = ""
        nowArtist = ""
        coverURL = nil
        status = .loading
        player.play()
        startMonitor()
        startMetadataPolling(for: station)
        rebuildNowPlaying()
    }

    func toggle() {
        switch status {
        case .playing, .loading:
            pause()
        case .paused, .idle:
            if current != nil {
                AudioSessionController.activate()
                player.play()
                status = .loading
                rebuildNowPlaying()
            }
        case .failed:
            if let current {
                self.current = nil
                play(current)
            }
        }
    }

    func pause() {
        player.pause()
        status = .paused
        rebuildNowPlaying()
    }

    func stop() {
        player.pause()
        player.replaceCurrentItem(with: nil)
        monitorTask?.cancel()
        metadataTask?.cancel()
        current = nil
        nowTitle = ""
        nowArtist = ""
        coverURL = nil
        status = .idle
        MPNowPlayingInfoCenter.default().nowPlayingInfo = nil
        cancelSleepTimer()
        AudioSessionController.deactivate()
    }

    func next() {
        step(by: 1)
    }

    func previous() {
        step(by: -1)
    }

    func toggleFavorite() {
        guard let current, let favorites else { return }
        favorites.toggle(current)
        rebuildNowPlaying()
    }

    // MARK: - Sleep timer

    func startSleepTimer(minutes: Int) {
        sleepTask?.cancel()
        sleepTimerEndsAt = Date().addingTimeInterval(Double(minutes) * 60)
        sleepTask = Task { [weak self] in
            try? await Task.sleep(for: .seconds(minutes * 60))
            guard !Task.isCancelled else { return }
            await MainActor.run {
                guard let self else { return }
                self.sleepTimerEndsAt = nil
                self.pause()
            }
        }
    }

    func cancelSleepTimer() {
        sleepTask?.cancel()
        sleepTask = nil
        sleepTimerEndsAt = nil
    }

    private func step(by offset: Int) {
        let pool = StationLibrary.all
        guard !pool.isEmpty else { return }
        let index = current.flatMap { active in pool.firstIndex { $0.id == active.id } } ?? 0
        let nextIndex = (index + offset + pool.count) % pool.count
        play(pool[nextIndex])
    }

    // MARK: - Monitoring

    private func startMonitor() {
        monitorTask?.cancel()
        monitorTask = Task { [weak self] in
            while !Task.isCancelled {
                guard let self else { return }
                self.tick()
                try? await Task.sleep(for: .milliseconds(500))
            }
        }
    }

    private func tick() {
        guard player.currentItem != nil else { return }
        if let error = player.currentItem?.error ?? player.error {
            fail(error.localizedDescription)
            return
        }
        switch player.timeControlStatus {
        case .playing:
            if status != .playing {
                status = .playing
                rebuildNowPlaying()
            }
        case .waitingToPlayAtSpecifiedRate:
            if status != .loading {
                status = .loading
            }
        case .paused:
            if status == .loading {
                status = .paused
            }
        @unknown default:
            break
        }
    }

    private func fail(_ message: String) {
        player.pause()
        status = .failed(message)
        rebuildNowPlaying()
    }

    private func startMetadataPolling(for station: Station) {
        metadataTask?.cancel()
        metadataTask = Task { [weak self] in
            while !Task.isCancelled {
                guard let self, self.current?.id == station.id else { return }
                if let meta = await MetadataService.shared.meta(channelID: station.channelID) {
                    let cover = await MetadataService.shared.coverURL(for: meta)
                    await MainActor.run {
                        guard self.current?.id == station.id else { return }
                        self.nowArtist = meta.artist?.capitalized ?? ""
                        self.nowTitle = meta.title?.capitalized ?? ""
                        self.coverURL = cover
                        self.rebuildNowPlaying()
                    }
                }
                try? await Task.sleep(for: .seconds(20))
            }
        }
    }

    // MARK: - Now Playing

    private func rebuildNowPlaying() {
        let station = current
        var info: [String: Any] = [
            MPMediaItemPropertyTitle: nowTitle.isEmpty ? (station?.name ?? "") : nowTitle,
            MPMediaItemPropertyArtist: nowArtist.isEmpty ? (station?.tagline ?? "") : nowArtist,
            MPMediaItemPropertyAlbumTitle: "I Love Music — Live Radio",
            MPNowPlayingInfoPropertyIsLiveStream: true,
            MPNowPlayingInfoPropertyPlaybackRate: status.isPlaying ? 1.0 : 0.0
        ]
        if let artwork = artworkImage(for: station) {
            info[MPMediaItemPropertyArtwork] = MPMediaItemArtwork(boundsSize: artwork.size) { _ in artwork }
        }
        MPNowPlayingInfoCenter.default().nowPlayingInfo = info
    }

    private func artworkImage(for station: Station?) -> UIImage? {
        guard let station else { return nil }
        let renderer = ImageRenderer(content: StationArtwork(station: station, showsGlyph: true).frame(width: 600, height: 600))
        renderer.scale = 1
        return renderer.uiImage
    }

    // MARK: - Remote commands & interruptions

    private func configureRemoteCommands() {
        let center = MPRemoteCommandCenter.shared()
        center.playCommand.isEnabled = true
        center.pauseCommand.isEnabled = true
        center.togglePlayPauseCommand.isEnabled = true
        center.nextTrackCommand.isEnabled = true
        center.previousTrackCommand.isEnabled = true
        center.stopCommand.isEnabled = true
        center.likeCommand.isEnabled = true

        center.playCommand.addTarget { [weak self] _ in
            Task { @MainActor in self?.resumeIfPossible() }
            return .success
        }
        center.pauseCommand.addTarget { [weak self] _ in
            Task { @MainActor in self?.pause() }
            return .success
        }
        center.togglePlayPauseCommand.addTarget { [weak self] _ in
            Task { @MainActor in self?.toggle() }
            return .success
        }
        center.nextTrackCommand.addTarget { [weak self] _ in
            Task { @MainActor in self?.next() }
            return .success
        }
        center.previousTrackCommand.addTarget { [weak self] _ in
            Task { @MainActor in self?.previous() }
            return .success
        }
        center.stopCommand.addTarget { [weak self] _ in
            Task { @MainActor in self?.stop() }
            return .success
        }
        center.likeCommand.addTarget { [weak self] _ in
            Task { @MainActor in self?.toggleFavorite() }
            return .success
        }
    }

    private func resumeIfPossible() {
        guard let current, !status.isPlaying else { return }
        if player.currentItem == nil {
            play(current)
        } else {
            AudioSessionController.activate()
            player.play()
            status = .loading
            rebuildNowPlaying()
        }
    }

    private func observeInterruptions() {
        let session = AVAudioSession.sharedInstance()
        interruptionTask = Task { [weak self] in
            for await note in NotificationCenter.default.notifications(named: AVAudioSession.didBecomeInactiveNotification, object: session) {
                guard let self else { return }
                let context = note.userInfo?[AVAudioSession.deactivationContextKey] as? AVAudioSession.DeactivationContext
                guard context?.source != .app else { continue }
                await MainActor.run { self.pause() }
            }
        }
        resumptionTask = Task { [weak self] in
            for await note in NotificationCenter.default.notifications(named: AVAudioSession.resumptionRecommendationNotification, object: session) {
                guard let self else { return }
                let context = note.userInfo?[AVAudioSession.resumptionContextKey] as? AVAudioSession.ResumptionContext
                guard context?.recommendation == .shouldResume else { continue }
                await MainActor.run { self.resumeIfPossible() }
            }
        }
    }
}
