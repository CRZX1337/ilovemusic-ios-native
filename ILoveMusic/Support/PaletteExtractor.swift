import SwiftUI
import UIKit

/// Derives a small, tonal palette from artwork pixels for the player mesh.
enum PaletteExtractor {
    static func palette(from image: UIImage, fallback: [Color]) -> [Color] {
        guard let cgImage = image.cgImage else { return fallback }
        let side = 8
        var pixels = [UInt8](repeating: 0, count: side * side * 4)
        guard let space = CGColorSpace(name: CGColorSpace.sRGB),
              let context = CGContext(data: &pixels,
                                      width: side,
                                      height: side,
                                      bitsPerComponent: 8,
                                      bytesPerRow: side * 4,
                                      space: space,
                                      bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue) else {
            return fallback
        }
        context.draw(cgImage, in: CGRect(x: 0, y: 0, width: side, height: side))

        var samples: [(r: Double, g: Double, b: Double, saturation: Double, luminance: Double)] = []
        for index in stride(from: 0, to: pixels.count, by: 4) {
            let r = Double(pixels[index]) / 255
            let g = Double(pixels[index + 1]) / 255
            let b = Double(pixels[index + 2]) / 255
            let maxC = max(r, g, b)
            let minC = min(r, g, b)
            let luminance = 0.2126 * r + 0.7152 * g + 0.0722 * b
            let saturation = maxC == 0 ? 0 : (maxC - minC) / maxC
            samples.append((r, g, b, saturation, luminance))
        }
        guard !samples.isEmpty else { return fallback }

        let vivid = samples.max { $0.saturation * (1 - abs($0.luminance - 0.55)) < $1.saturation * (1 - abs($1.luminance - 0.55)) }
        let deep = samples.min { $0.luminance < $1.luminance }
        let mid = samples.randomElement()

        func color(_ sample: (r: Double, g: Double, b: Double, saturation: Double, luminance: Double)?, boost: Double) -> Color? {
            guard let sample else { return nil }
            let grey = sample.luminance
            func channel(_ value: Double) -> Double {
                (grey + (value - grey) * boost).clamped(to: 0...1)
            }
            return Color(.sRGB, red: channel(sample.r), green: channel(sample.g), blue: channel(sample.b), opacity: 1)
        }

        let result = [color(vivid, boost: 1.35), color(mid, boost: 1.2), color(deep, boost: 1.0)].compactMap { $0 }
        return result.isEmpty ? fallback : result
    }
}

extension Double {
    func clamped(to range: ClosedRange<Double>) -> Double {
        min(range.upperBound, max(range.lowerBound, self))
    }
}
