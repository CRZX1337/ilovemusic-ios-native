import Foundation

/// The public web player exposes the current track per channel through this TYPO3 endpoint.
/// The audio streams themselves carry no in-band ICY metadata (`icy-metaint: 0`), so the
/// title has to be polled here instead of read from the stream.
actor MetadataService {
    static let shared = MetadataService()

    struct Meta: Decodable, Sendable {
        let channel_id: String
        let artist: String?
        let title: String?
        let cover: String?
    }

    private var cache: [String: Meta] = [:]
    private var fetchedAt = Date.distantPast
    private let endpoint = URL(string: "https://ilovemusic.de/typo3conf/ext/ep_channel/Scripts/playlist.php")!

    func meta(channelID: String) async -> Meta? {
        if Date().timeIntervalSince(fetchedAt) < 10, let hit = cache[channelID] {
            return hit
        }
        var request = URLRequest(url: endpoint, timeoutInterval: 12)
        request.setValue("https://ilovemusic.de/streams", forHTTPHeaderField: "Referer")
        guard let (data, _) = try? await URLSession.shared.data(for: request),
              let decoded = try? JSONDecoder().decode([String: Meta].self, from: data) else {
            return cache[channelID]
        }
        var rebuilt: [String: Meta] = [:]
        for meta in decoded.values {
            rebuilt[meta.channel_id] = meta
        }
        cache = rebuilt
        fetchedAt = Date()
        return cache[channelID]
    }

    func coverURL(for meta: Meta) -> URL? {
        guard let path = meta.cover, !path.isEmpty else { return nil }
        return URL(string: "https://ilovemusic.de" + path)
    }
}
