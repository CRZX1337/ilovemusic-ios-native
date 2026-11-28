import SwiftUI
import UIKit

struct PlayerView: View {
    let station: Station
    @Binding var isExpanded: Bool
    var namespace: Namespace.ID
    var onGoToStation: () -> Void

    @Environment(RadioPlayer.self) private var player
    @Environment(FavoritesStore.self) private var favorites
    @Environment(\.accessibilityReduceTransparency) private var systemReduceTransparency
    @Environment(\.glassReduce) private var glassReduce

    @State private var drag: CGFloat = 0
    @State private var palette: [Color] = []
    @State private var showStationList = false

    private var reduceTransparency: Bool { systemReduceTransparency || glassReduce }

    private var title: String { player.nowTitle.isEmpty ? station.shortName : player.nowTitle }
    private var subtitle: String { player.nowArtist.isEmpty ? station.tagline : player.nowArtist }

    var body: some View {
        GeometryReader { proxy in
            let artSide = min(proxy.size.width - 64, proxy.size.height * 0.40)
            ZStack {
                MeshBackground(colors: palette.isEmpty ? station.gradient : palette, isPlaying: player.isPlaying)

                VStack(spacing: 0) {
                    topBar
                    Spacer(minLength: 10)
                    artwork(side: artSide)
                    Spacer(minLength: 18)
                    titleRow
                        .padding(.top, 4)
                    liveRow
                        .padding(.top, 10)
                    Spacer(minLength: 16)
                    transport
                    Spacer(minLength: 14)
                    VolumeSlider()
                    Spacer(minLength: 14)
                    bottomRow
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 12)
            }
            .clipShape(UnevenRoundedRectangle(topLeadingRadius: 16, topTrailingRadius: 16))
            .scaleEffect(scale, anchor: .bottom)
            .offset(y: max(0, drag))
            .gesture(dismissGesture)
        }
        .ignoresSafeArea(edges: .bottom)
        .sensoryFeedback(.impact(weight: .light), trigger: player.isPlaying)
        .sheet(isPresented: $showStationList) {
            StationListSheet(current: station) { picked in
                player.play(picked)
            }
        }
        .task(id: paletteKey) { await loadPalette() }
        .task {
            guard LaunchOptions.contains("-stationList") else { return }
            try? await Task.sleep(for: .milliseconds(900))
            showStationList = true
        }
        .accessibilityAddTraits(.isModal)
    }

    private var scale: CGFloat {
        1 - min(max(drag, 0) / 1600, 0.06)
    }

    private var paletteKey: String {
        "\(station.id)|\(player.coverURL?.absoluteString ?? "")"
    }

    // MARK: - Sections

    private var topBar: some View {
        ZStack {
            Capsule()
                .fill(.white.opacity(0.55))
                .frame(width: 36, height: 5)
                .frame(maxHeight: .infinity, alignment: .top)
                .padding(.top, 8)

            HStack {
                GlassIconButton(systemName: "chevron.down", size: 38, tint: .white, accessibilityLabel: "Close player") {
                    close()
                }
                Spacer()
                liveBadge
            }
            .padding(.top, 20)
        }
        .frame(height: 62)
    }

    private var liveBadge: some View {
        HStack(spacing: 6) {
            Circle()
                .fill(Color(hex: "#FF5A78"))
                .frame(width: 6, height: 6)
                .opacity(player.isPlaying ? 1 : 0.4)
            Text("LIVE")
                .font(.caption2.weight(.bold))
                .tracking(1.4)
                .foregroundStyle(.white.opacity(0.9))
        }
        .padding(.horizontal, 11)
        .padding(.vertical, 7)
        .glassSurface(reduceTransparency: reduceTransparency, tint: .white, interactive: false)
        .accessibilityLabel("Live stream")
    }

    private func artwork(side: CGFloat) -> some View {
        Group {
            if let coverURL = player.coverURL {
                AsyncImage(url: coverURL) { phase in
                    if let image = phase.image {
                        image.resizable().scaledToFill()
                    } else {
                        StationLogo(station: station)
                    }
                }
            } else {
                StationLogo(station: station)
            }
        }
        .frame(width: side, height: side)
        .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 22, style: .continuous)
                .strokeBorder(.white.opacity(0.14), lineWidth: 0.5)
        }
        .shadow(color: .black.opacity(0.45), radius: 26, y: 18)
        .scaleEffect(player.isPlaying ? 1 : 0.9)
        .animation(Theme.softSpring, value: player.isPlaying)
        .matchedGeometryEffect(id: "artwork", in: namespace, isSource: isExpanded)
        .accessibilityLabel("Artwork for \(station.shortName)")
    }

    private var titleRow: some View {
        HStack(alignment: .top, spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                MarqueeText(text: title, font: .system(size: 22, weight: .bold), height: 28)
                    .foregroundStyle(.white)
                Text(subtitle)
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.65))
                    .lineLimit(2)
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            GlassIconButton(
                systemName: favorites.contains(station) ? "heart.fill" : "heart",
                size: 40,
                tint: favorites.contains(station) ? Color(hex: "#FF5A78") : .white,
                accessibilityLabel: favorites.contains(station) ? "Remove from favorites" : "Add to favorites"
            ) {
                player.toggleFavorite()
                Haptics.selection()
            }

            Menu {
                ShareLink(item: stationPageURL) {
                    Label("Share station", systemImage: "square.and.arrow.up")
                }
                Button {
                    close()
                    onGoToStation()
                } label: {
                    Label("Go to station", systemImage: "dot.radiowaves.left.and.right")
                }
                Button {
                    UIPasteboard.general.string = "\(station.name) — \(station.streamURL.absoluteString)"
                    Haptics.success()
                } label: {
                    Label("Copy stream info", systemImage: "doc.on.doc")
                }
            } label: {
                Image(systemName: "ellipsis")
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(width: 40, height: 40)
                    .contentShape(Circle())
            }
            .buttonStyle(.plain)
            .glassSurface(reduceTransparency: reduceTransparency, shape: Circle())
            .accessibilityLabel("More")
        }
    }

    private var liveRow: some View {
        HStack(spacing: 10) {
            EqualizerBars(isActive: player.isPlaying, maxHeight: 12)
            Text("Live radio · no rewind")
                .font(.caption)
                .foregroundStyle(.white.opacity(0.55))
            Spacer()
        }
    }

    private var transport: some View {
        HStack(spacing: 46) {
            transportButton(systemName: "backward.end.fill", size: 30, label: "Previous station") {
                player.previous()
                Haptics.tap()
            }

            Button {
                player.toggle()
                Haptics.tap()
            } label: {
                Image(systemName: player.isPlaying ? "pause.fill" : "play.fill")
                    .font(.system(size: 42, weight: .medium))
                    .foregroundStyle(.white)
                    .frame(width: 64, height: 64)
                    .contentShape(Rectangle())
                    .symbolEffect(.bounce, value: player.isPlaying)
                    .contentTransition(.symbolEffect(.replace))
            }
            .buttonStyle(.plain)
            .accessibilityLabel(player.isPlaying ? "Pause" : "Play")

            transportButton(systemName: "forward.end.fill", size: 30, label: "Next station") {
                player.next()
                Haptics.tap()
            }
        }
        .frame(maxWidth: .infinity)
    }

    private func transportButton(systemName: String, size: CGFloat, label: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: systemName)
                .font(.system(size: size, weight: .medium))
                .foregroundStyle(.white.opacity(0.92))
                .frame(width: 60, height: 56)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(label)
    }

    private var bottomRow: some View {
        HStack(spacing: 0) {
            Spacer(minLength: 0)
            AirPlayButton()
                .frame(width: 22, height: 22)
                .frame(width: 48, height: 44)
                .accessibilityLabel("AirPlay")
            Spacer(minLength: 0)
            sleepTimerButton
            Spacer(minLength: 0)
            Button {
                showStationList = true
                Haptics.tap()
            } label: {
                Image(systemName: "list.bullet")
                    .font(.system(size: 18, weight: .medium))
                    .foregroundStyle(.white.opacity(0.9))
                    .frame(width: 48, height: 44)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Station list")
            Spacer(minLength: 0)
        }
    }

    private var sleepTimerButton: some View {
        Menu {
            Button("Off") { player.cancelSleepTimer() }
            ForEach([15, 30, 45, 60], id: \.self) { minutes in
                Button("\(minutes) minutes") { player.startSleepTimer(minutes: minutes) }
            }
        } label: {
            ZStack(alignment: .topTrailing) {
                Image(systemName: "moon.zzz")
                    .font(.system(size: 18, weight: .medium))
                    .foregroundStyle(player.sleepTimerEndsAt == nil ? .white.opacity(0.9) : Color(hex: "#FFD166"))
                    .frame(width: 48, height: 44)
                if player.sleepTimerEndsAt != nil {
                    Circle()
                        .fill(Color(hex: "#FFD166"))
                        .frame(width: 5, height: 5)
                        .offset(x: -2, y: 6)
                }
            }
            .contentShape(Rectangle())
        }
        .accessibilityLabel("Sleep timer")
    }

    private var stationPageURL: URL {
        URL(string: "https://ilovemusic.de/\(station.id)") ?? URL(string: "https://ilovemusic.de")!
    }

    // MARK: - Gestures

    private var dismissGesture: some Gesture {
        DragGesture(minimumDistance: 10)
            .onChanged { value in
                drag = value.translation.height > 0 ? value.translation.height : value.translation.height / 4
            }
            .onEnded { value in
                let shouldClose = value.translation.height > 130 || value.predictedEndTranslation.height > 320
                if shouldClose {
                    drag = value.translation.height
                    close()
                } else {
                    withAnimation(Theme.softSpring) { drag = 0 }
                }
            }
    }

    private func close() {
        Haptics.tap()
        withAnimation(Theme.softSpring) { isExpanded = false }
        drag = 0
    }

    private func loadPalette() async {
        let source: UIImage?
        if let coverURL = player.coverURL {
            source = await LogoStore.shared.image(for: coverURL)
        } else if let logoURL = station.logoURL {
            source = await LogoStore.shared.image(for: logoURL)
        } else {
            source = nil
        }
        guard let source, player.current?.id == station.id else { return }
        let derived = PaletteExtractor.palette(from: source, fallback: station.gradient)
        withAnimation(.easeInOut(duration: 1.2)) { palette = derived }
    }
}

/// Station switcher that keeps the player open.
struct StationListSheet: View {
    let current: Station
    var onPick: (Station) -> Void

    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            List(StationLibrary.all) { station in
                Button {
                    onPick(station)
                    dismiss()
                } label: {
                    HStack(spacing: 12) {
                        StationLogo(station: station)
                            .frame(width: 42, height: 42)
                            .clipShape(RoundedRectangle(cornerRadius: 9, style: .continuous))
                        VStack(alignment: .leading, spacing: 2) {
                            Text(station.shortName)
                                .font(.subheadline.weight(.semibold))
                                .foregroundStyle(.primary)
                            Text(station.category)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        Spacer()
                        if station.id == current.id {
                            Image(systemName: "waveform")
                                .foregroundStyle(.secondary)
                        }
                    }
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .listRowBackground(Color.clear)
            }
            .listStyle(.plain)
            .navigationTitle("Stations")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { dismiss() }
                }
            }
        }
        .presentationDetents([.medium, .large])
        .presentationDragIndicator(.visible)
    }
}
