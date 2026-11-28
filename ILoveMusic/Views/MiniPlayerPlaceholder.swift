import SwiftUI

/// Apple Music shows a resting accessory slot too. Keep the bar, but make it a clear idle state.
struct MiniPlayerPlaceholder: View {
    var onPlay: () -> Void
    var onBrowse: () -> Void

    @Environment(\.accessibilityReduceTransparency) private var systemReduceTransparency
    @Environment(\.glassReduce) private var glassReduce

    private var reduceTransparency: Bool { systemReduceTransparency || glassReduce }

    var body: some View {
        HStack(spacing: 11) {
            ZStack {
                RoundedRectangle(cornerRadius: 9, style: .continuous)
                    .fill(.white.opacity(0.10))
                Image(systemName: "dot.radiowaves.left.and.right")
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(.secondary)
            }
            .frame(width: 36, height: 36)

            VStack(alignment: .leading, spacing: 1) {
                Text("Not Playing")
                    .font(.subheadline.weight(.semibold))
                    .lineLimit(1)
                Text("Pick a station")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }

            Spacer(minLength: 4)

            Button(action: onPlay) {
                Image(systemName: "play.fill")
                    .font(.system(size: 15, weight: .bold))
                    .frame(width: 36, height: 36)
                    .contentShape(Circle())
            }
            .buttonStyle(.glass)
            .buttonBorderShape(.circle)
            .accessibilityLabel("Play I Love Radio")

            Button(action: onBrowse) {
                Image(systemName: "chevron.up")
                    .font(.system(size: 13, weight: .bold))
                    .frame(width: 30, height: 30)
                    .contentShape(Circle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Browse stations")
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 4)
        .contentShape(Rectangle())
        .onTapGesture(perform: onBrowse)
        .opacity(reduceTransparency ? 1 : 0.92)
    }
}
