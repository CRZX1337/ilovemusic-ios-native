import SwiftUI

extension Color {
    init(hex: String) {
        let cleaned = hex.trimmingCharacters(in: CharacterSet(charactersIn: "#"))
        var value: UInt64 = 0
        Scanner(string: cleaned).scanHexInt64(&value)
        let r, g, b, a: Double
        switch cleaned.count {
        case 8:
            r = Double((value >> 24) & 0xFF) / 255
            g = Double((value >> 16) & 0xFF) / 255
            b = Double((value >> 8) & 0xFF) / 255
            a = Double(value & 0xFF) / 255
        default:
            r = Double((value >> 16) & 0xFF) / 255
            g = Double((value >> 8) & 0xFF) / 255
            b = Double(value & 0xFF) / 255
            a = 1
        }
        self.init(.sRGB, red: r, green: g, blue: b, opacity: a)
    }
}

enum Theme {
    static let canvas = Color(hex: "#08090B")
    static let canvasLight = Color(hex: "#F4F5F7")
    static let hairline = Color.white.opacity(0.12)
    static let spring = Animation.spring(response: 0.42, dampingFraction: 0.82)
    static let softSpring = Animation.spring(response: 0.55, dampingFraction: 0.88)
}

extension View {
    /// Liquid Glass with an opaque fallback for Reduce Transparency.
    func glassSurface(reduceTransparency: Bool, tint: Color? = nil, interactive: Bool = true, shape: some InsettableShape = Capsule()) -> some View {
        modifier(GlassSurfaceModifier(reduceTransparency: reduceTransparency, tint: tint, interactive: interactive, shape: shape))
    }
}

private struct GlassSurfaceModifier<S: InsettableShape>: ViewModifier {
    let reduceTransparency: Bool
    let tint: Color?
    let interactive: Bool
    let shape: S

    private var glassStyle: Glass {
        var base: Glass = tint.map { Glass.regular.tint($0.opacity(0.35)) } ?? Glass.regular
        if interactive {
            base = base.interactive()
        }
        return base
    }

    @ViewBuilder
    func body(content: Content) -> some View {
        if reduceTransparency {
            content
                .background(shape.fill(Color(hex: "#1B1D21")))
                .overlay(shape.strokeBorder(Theme.hairline, lineWidth: 1))
        } else {
            content.glassEffect(glassStyle, in: shape)
        }
    }
}

/// 2048 pt wide ambient wash built from the current station palette.
struct AmbientBackground: View {
    let colors: [Color]
    var intensity: Double = 1
    @Environment(\.accessibilityReduceTransparency) private var reduceTransparency
    @Environment(\.colorScheme) private var scheme

    var body: some View {
        ZStack {
            (scheme == .dark ? Theme.canvas : Theme.canvasLight)
            if !reduceTransparency {
                GeometryReader { proxy in
                    let size = proxy.size
                    ZStack {
                        blob(colors.first ?? .black, at: CGPoint(x: size.width * 0.18, y: size.height * 0.12), radius: size.width * 0.9)
                        blob(colors.count > 1 ? colors[1] : colors[0], at: CGPoint(x: size.width * 0.92, y: size.height * 0.28), radius: size.width * 0.8)
                        blob(colors.count > 2 ? colors[2] : colors[0], at: CGPoint(x: size.width * 0.5, y: size.height * 0.95), radius: size.width)
                    }
                    .blur(radius: 70)
                    .opacity(0.55 * intensity)
                }
            }
        }
        .ignoresSafeArea()
    }

    private func blob(_ color: Color, at point: CGPoint, radius: CGFloat) -> some View {
        Circle()
            .fill(color)
            .frame(width: radius, height: radius)
            .position(point)
    }
}

private struct GlassReduceKey: EnvironmentKey {
    static let defaultValue = false
}

extension EnvironmentValues {
    /// Launch-argument override so CI can screenshot the Reduce Transparency fallback.
    var glassReduce: Bool {
        get { self[GlassReduceKey.self] }
        set { self[GlassReduceKey.self] = newValue }
    }
}
