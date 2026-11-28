import SwiftUI

struct StationCard: View {
    let station: Station
    var isPlaying: Bool
    var isFavorite: Bool
    var onTap: () -> Void
    var onFavorite: () -> Void

    @Environment(\.accessibilityReduceTransparency) private var systemReduceTransparency
    @Environment(\.glassReduce) private var glassReduce

    private var reduceTransparency: Bool { systemReduceTransparency || glassReduce }
    @GestureState private var pressed = false

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            StationArtwork(station: station)
                .aspectRatio(1, contentMode: .fit)
                .frame(maxWidth: .infinity)
                .clipShape(RoundedRectangle(cornerRadius: 26, style: .continuous))
                .overlay(alignment: .topTrailing) {
                    Button(action: onFavorite) {
                        Image(systemName: isFavorite ? "heart.fill" : "heart")
                            .font(.system(size: 13, weight: .bold))
                            .foregroundStyle(isFavorite ? Color(hex: "#FF5A78") : .white)
                            .frame(width: 30, height: 30)
                            .contentShape(Circle())
                    }
                    .buttonStyle(.plain)
                    .glassSurface(reduceTransparency: reduceTransparency, interactive: true, shape: Circle())
                    .padding(10)
                    .accessibilityLabel(isFavorite ? "Remove \(station.shortName) from favorites" : "Add \(station.shortName) to favorites")
                }
                .overlay(alignment: .bottomLeading) {
                    if isPlaying {
                        EqualizerBars(isActive: true, maxHeight: 14)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 7)
                            .glassSurface(reduceTransparency: reduceTransparency, interactive: false)
                            .padding(10)
                            .accessibilityHidden(true)
                    }
                }
                .overlay {
                    RoundedRectangle(cornerRadius: 26, style: .continuous)
                        .strokeBorder(.white.opacity(0.12), lineWidth: 1)
                }
                .scaleEffect(pressed ? 0.97 : 1)
                .animation(Theme.spring, value: pressed)
                .contentShape(RoundedRectangle(cornerRadius: 26, style: .continuous))
                .onTapGesture(perform: onTap)
                .simultaneousGesture(
                    DragGesture(minimumDistance: 0)
                        .updating($pressed) { _, state, _ in state = true }
                )
                .accessibilityAddTraits(.isButton)
                .accessibilityLabel("\(station.shortName). \(station.tagline)")

            VStack(alignment: .leading, spacing: 2) {
                Text(station.shortName)
                    .font(.headline)
                    .foregroundStyle(.primary)
                    .lineLimit(2)
                    .minimumScaleFactor(0.85)
                Text(isPlaying ? "On air" : station.tagline)
                    .font(.subheadline)
                    .foregroundStyle(isPlaying ? .primary : .secondary)
                    .lineLimit(1)
            }
        }
    }
}

struct StationGrid: View {
    let stations: [Station]

    @Environment(RadioPlayer.self) private var player
    @Environment(FavoritesStore.self) private var favorites
    @Environment(\.dynamicTypeSize) private var typeSize

    private var columns: [GridItem] {
        typeSize.isAccessibilitySize
            ? [GridItem(.flexible())]
            : [GridItem(.adaptive(minimum: 148), spacing: 16)]
    }

    var body: some View {
        LazyVGrid(columns: columns, alignment: .leading, spacing: 24) {
            ForEach(stations) { station in
                StationCard(
                    station: station,
                    isPlaying: player.current?.id == station.id && player.isPlaying,
                    isFavorite: favorites.contains(station),
                    onTap: {
                        player.play(station)
                        Haptics.tap()
                    },
                    onFavorite: {
                        favorites.toggle(station)
                        Haptics.selection()
                    }
                )
            }
        }
    }
}

enum Haptics {
    static func tap() {
        UIImpactFeedbackGenerator(style: .light).impactOccurred()
    }

    static func selection() {
        UISelectionFeedbackGenerator().selectionChanged()
    }

    static func success() {
        UINotificationFeedbackGenerator().notificationOccurred(.success)
    }
}
