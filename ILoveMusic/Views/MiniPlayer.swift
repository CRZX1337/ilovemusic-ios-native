import SwiftUI

struct MiniPlayer: View {
    let station: Station
    @Binding var isExpanded: Bool
    var namespace: Namespace.ID

    @Environment(RadioPlayer.self) private var player
    @Environment(\.accessibilityReduceTransparency) private var systemReduceTransparency
    @Environment(\.glassReduce) private var glassReduce

    private var reduceTransparency: Bool { systemReduceTransparency || glassReduce }
    @Environment(\.tabViewBottomAccessoryPlacement) private var placement

    private var title: String {
        player.nowTitle.isEmpty ? station.shortName : player.nowTitle
    }

    private var subtitle: String {
        player.nowArtist.isEmpty ? station.tagline : player.nowArtist
    }

    var body: some View {
        HStack(spacing: 11) {
            StationArtwork(station: station)
                .frame(width: 36, height: 36)
                .clipShape(RoundedRectangle(cornerRadius: 9, style: .continuous))
                .matchedGeometryEffect(id: "artwork", in: namespace, isSource: !isExpanded)

            VStack(alignment: .leading, spacing: 1) {
                Text(title)
                    .font(.subheadline.weight(.semibold))
                    .lineLimit(1)
                Text(subtitle)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }

            Spacer(minLength: 4)

            if placement != .inline {
                EqualizerBars(isActive: player.isPlaying, maxHeight: 13)
                    .padding(.trailing, 2)
            }

            Button {
                player.toggle()
                Haptics.tap()
            } label: {
                Image(systemName: player.isPlaying ? "pause.fill" : "play.fill")
                    .font(.system(size: 15, weight: .bold))
                    .frame(width: 36, height: 36)
                    .contentShape(Circle())
            }
            .buttonStyle(.glass)
            .buttonBorderShape(.circle)
            .accessibilityLabel(player.isPlaying ? "Pause" : "Play")

            Button {
                withAnimation(Theme.softSpring) { isExpanded = true }
                Haptics.tap()
            } label: {
                Image(systemName: "chevron.up")
                    .font(.system(size: 13, weight: .bold))
                    .frame(width: 30, height: 30)
                    .contentShape(Circle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Open player")
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 4)
        .contentShape(Rectangle())
        .onTapGesture {
            withAnimation(Theme.softSpring) { isExpanded = true }
            Haptics.tap()
        }
        .accessibilityElement(children: .contain)
        .accessibilityAction(named: "Open player") {
            withAnimation(Theme.softSpring) { isExpanded = true }
        }
    }
}
