import SwiftUI

/// Station artwork: official channel logo when available, gradient card while loading and as fallback.
struct StationLogo: View {
    let station: Station
    var showsGlyph = true

    @State private var image: UIImage?
    @Environment(\.accessibilityReduceTransparency) private var systemReduceTransparency
    @Environment(\.glassReduce) private var glassReduce

    var body: some View {
        ZStack {
            StationArtwork(station: station, showsGlyph: showsGlyph)
            if let image {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
                    .transition(.opacity)
            }
        }
        .animation(.easeOut(duration: 0.28), value: image)
        .task(id: station.logoURL) {
            guard let url = station.logoURL else { return }
            if let cached = await LogoStore.shared.image(for: url) {
                image = cached
            }
        }
        .accessibilityHidden(true)
    }
}
