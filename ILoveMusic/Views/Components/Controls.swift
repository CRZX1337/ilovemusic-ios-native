import AVKit
import SwiftUI

/// Deterministic gradient artwork per station: no network images, no third-party assets.
struct StationArtwork: View {
    let station: Station
    var showsGlyph = true

    var body: some View {
        GeometryReader { proxy in
            let side = min(proxy.size.width, proxy.size.height)
            ZStack {
                LinearGradient(colors: station.gradient, startPoint: .topLeading, endPoint: .bottomTrailing)
                RadialGradient(colors: [.white.opacity(0.30), .clear],
                               center: .init(x: 0.82, y: 0.08),
                               startRadius: 1,
                               endRadius: side * 0.85)
                RadialGradient(colors: [(station.gradient.last ?? .black).opacity(0.95), .clear],
                               center: .init(x: 0.15, y: 1.05),
                               startRadius: 1,
                               endRadius: side * 0.9)
                Text(station.initials)
                    .font(.system(size: side * 0.42, weight: .heavy, design: .rounded))
                    .foregroundStyle(.white.opacity(0.13))
                    .offset(x: -side * 0.06, y: side * 0.06)
                if showsGlyph {
                    Image(systemName: station.glyph)
                        .font(.system(size: side * 0.26, weight: .semibold))
                        .foregroundStyle(.white.opacity(0.92))
                        .shadow(color: .black.opacity(0.25), radius: 8, y: 2)
                }
                LinearGradient(colors: [.clear, .black.opacity(0.32)], startPoint: .center, endPoint: .bottom)
            }
        }
        .clipped()
    }
}

struct EqualizerBars: View {
    var isActive: Bool
    var tint: Color = .white
    var barCount: Int = 4
    var maxHeight: CGFloat = 16

    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        TimelineView(.animation(minimumInterval: 1 / 24, paused: !isActive || reduceMotion)) { context in
            let time = context.date.timeIntervalSinceReferenceDate
            HStack(alignment: .bottom, spacing: max(2, maxHeight * 0.16)) {
                ForEach(0..<barCount, id: \.self) { index in
                    Capsule()
                        .fill(tint)
                        .frame(width: max(2, maxHeight * 0.18), height: height(index: index, time: time))
                }
            }
            .frame(height: maxHeight, alignment: .bottom)
        }
        .accessibilityHidden(true)
    }

    private func height(index: Int, time: TimeInterval) -> CGFloat {
        guard isActive else { return maxHeight * 0.22 }
        guard !reduceMotion else { return maxHeight * 0.7 }
        let phase = time * 4.2 + Double(index) * 1.35
        let wave = 0.5 + 0.5 * sin(phase)
        let secondary = 0.5 + 0.5 * sin(phase * 1.7 + 0.8)
        return maxHeight * (0.22 + 0.78 * CGFloat((wave * 0.65 + secondary * 0.35)))
    }
}

struct GlassIconButton: View {
    let systemName: String
    var size: CGFloat = 48
    var tint: Color = .primary
    var isActive: Bool = false
    var accessibilityLabel: String
    var action: () -> Void

    @Environment(\.accessibilityReduceTransparency) private var systemReduceTransparency
    @Environment(\.glassReduce) private var glassReduce

    private var reduceTransparency: Bool { systemReduceTransparency || glassReduce }
    @State private var pressed = false

    var body: some View {
        Button(action: action) {
            Image(systemName: systemName)
                .font(.system(size: size * 0.36, weight: .semibold))
                .foregroundStyle(tint)
                .frame(width: size, height: size)
                .contentShape(Circle())
        }
        .buttonStyle(.plain)
        .glassSurface(reduceTransparency: reduceTransparency, shape: Circle())
        .scaleEffect(pressed ? 0.92 : 1)
        .animation(Theme.spring, value: pressed)
        .simultaneousGesture(
            DragGesture(minimumDistance: 0)
                .onChanged { _ in pressed = true }
                .onEnded { _ in pressed = false }
        )
        .accessibilityLabel(accessibilityLabel)
        .accessibilityAddTraits(isActive ? .isSelected : [])
    }
}

/// System AirPlay route picker wrapped for SwiftUI.
struct AirPlayButton: UIViewRepresentable {
    var tint: UIColor = .white

    func makeUIView(context: Context) -> AVRoutePickerView {
        let view = AVRoutePickerView()
        view.tintColor = tint
        view.activeTintColor = tint
        view.prioritizesVideoDevices = false
        view.backgroundColor = .clear
        return view
    }

    func updateUIView(_ uiView: AVRoutePickerView, context: Context) {
        uiView.tintColor = tint
        uiView.activeTintColor = tint
    }
}

struct VolumeSlider: View {
    @Binding var volume: Double
    @Environment(\.accessibilityReduceTransparency) private var systemReduceTransparency
    @Environment(\.glassReduce) private var glassReduce

    private var reduceTransparency: Bool { systemReduceTransparency || glassReduce }

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "speaker.fill")
                .font(.footnote)
                .foregroundStyle(.secondary)
            GeometryReader { proxy in
                let width = proxy.size.width
                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(.white.opacity(reduceTransparency ? 0.16 : 0.10))
                    Capsule()
                        .fill(.white.opacity(0.85))
                        .frame(width: max(8, width * volume))
                }
                .frame(height: 8)
                .contentShape(Rectangle())
                .gesture(
                    DragGesture(minimumDistance: 0)
                        .onChanged { value in
                            volume = min(1, max(0, value.location.x / max(width, 1)))
                        }
                )
            }
            .frame(height: 24)
            Image(systemName: "speaker.wave.3.fill")
                .font(.footnote)
                .foregroundStyle(.secondary)
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Volume")
        .accessibilityValue("\(Int(volume * 100)) percent")
        .accessibilityAdjustableAction { direction in
            switch direction {
            case .increment: volume = min(1, volume + 0.1)
            case .decrement: volume = max(0, volume - 0.1)
            @unknown default: break
            }
        }
    }
}
