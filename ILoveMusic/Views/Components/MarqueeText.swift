import SwiftUI

/// Single-line text that scrolls back and forth when it does not fit.
struct MarqueeText: View {
    let text: String
    var font: Font
    var height: CGFloat = 30
    var speed: Double = 34

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var textWidth: CGFloat = 0
    @State private var containerWidth: CGFloat = 0
    @State private var animating = false

    private var overflows: Bool { textWidth > containerWidth + 4 }

    var body: some View {
        GeometryReader { proxy in
            Text(text)
                .font(font)
                .lineLimit(1)
                .fixedSize(horizontal: true, vertical: false)
                .background(
                    GeometryReader { internalProxy in
                        Color.clear.onAppear { textWidth = internalProxy.size.width }
                    }
                )
                .offset(x: animating ? -(textWidth - containerWidth) : 0)
                .frame(width: proxy.size.width, alignment: .leading)
                .clipped()
                .onAppear {
                    containerWidth = proxy.size.width
                    restart()
                }
                .onChange(of: proxy.size.width) { _, newValue in
                    containerWidth = newValue
                    restart()
                }
                .onChange(of: text) { _, _ in
                    restart()
                }
        }
        .frame(height: height)
    }

    private func restart() {
        animating = false
        guard overflows, !reduceMotion else { return }
        let distance = Double(textWidth - containerWidth)
        withAnimation(.linear(duration: max(2.4, distance / speed)).delay(0.9).repeatForever(autoreverses: true)) {
            animating = true
        }
    }
}
