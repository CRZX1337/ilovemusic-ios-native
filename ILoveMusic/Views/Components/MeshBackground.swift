import SwiftUI

/// Slowly drifting blurred colour mesh, crossfading when the palette changes.
struct MeshBackground: View {
    let colors: [Color]
    var isPlaying: Bool

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.accessibilityReduceTransparency) private var systemReduce
    @Environment(\.glassReduce) private var glassReduce

    @State private var previous: [Color] = []
    @State private var currentOpacity: Double = 1

    private var reduceTransparency: Bool { systemReduce || glassReduce }

    var body: some View {
        ZStack {
            (reduceTransparency ? Color(hex: "#0E0F12") : Theme.canvas)
            if !reduceTransparency {
                if !previous.isEmpty {
                    mesh(previous).opacity(1 - currentOpacity)
                }
                mesh(colors).opacity(currentOpacity)
            }
        }
        .ignoresSafeArea()
        .onChange(of: colors) { old, _ in
            previous = old
            currentOpacity = 0
            withAnimation(.easeInOut(duration: 1.8)) { currentOpacity = 1 }
        }
    }

    private func mesh(_ palette: [Color]) -> some View {
        TimelineView(.animation(minimumInterval: 1 / 20, paused: reduceMotion || !isPlaying)) { context in
            let time = context.date.timeIntervalSinceReferenceDate
            GeometryReader { proxy in
                let width = proxy.size.width
                let height = proxy.size.height
                ZStack {
                    blob(palette[safe: 0] ?? .black, size: width * 1.15)
                        .position(x: width * (0.28 + 0.05 * sin(time * 0.11)),
                                  y: height * (0.18 + 0.04 * cos(time * 0.09)))
                    blob(palette[safe: 1] ?? .black, size: width * 0.95)
                        .position(x: width * (0.82 + 0.05 * cos(time * 0.08)),
                                  y: height * (0.34 + 0.05 * sin(time * 0.12)))
                    blob(palette[safe: 2] ?? .black, size: width * 1.2)
                        .position(x: width * (0.5 + 0.04 * sin(time * 0.07)),
                                  y: height * (0.92 + 0.03 * cos(time * 0.1)))
                }
                .blur(radius: 90)
                .opacity(0.85)
                .saturation(1.1)
            }
        }
        .ignoresSafeArea()
        .overlay {
            LinearGradient(colors: [.black.opacity(0.10), .black.opacity(0.62)],
                           startPoint: .top,
                           endPoint: .bottom)
                .ignoresSafeArea()
        }
    }

    private func blob(_ color: Color, size: CGFloat) -> some View {
        Circle()
            .fill(color)
            .frame(width: size, height: size)
    }
}

extension Array {
    subscript(safe index: Int) -> Element? {
        indices.contains(index) ? self[index] : nil
    }
}
