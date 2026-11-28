import ImageIO
import UIKit

/// Runtime logo loader with memory + disk cache. No image files live in the repository,
/// only the URLs published by listChannels.php.
actor LogoStore {
    static let shared = LogoStore()

    private let memory = NSCache<NSString, UIImage>()
    private var inflight: [String: Task<UIImage?, Never>] = [:]
    private let directory: URL = {
        let base = FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask)[0]
        let dir = base.appendingPathComponent("station-logos", isDirectory: true)
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        return dir
    }()

    init() {
        memory.countLimit = 120
        memory.totalCostLimit = 40 * 1024 * 1024
    }

    func image(for url: URL) async -> UIImage? {
        let key = url.absoluteString
        if let cached = memory.object(forKey: key as NSString) { return cached }
        if let existing = inflight[key] { return await existing.value }

        let task = Task<UIImage?, Never> { [directory] in
            let file = directory.appendingPathComponent(Self.fileName(for: key))
            if let data = try? Data(contentsOf: file), let image = Self.decode(data) {
                return image
            }
            var request = URLRequest(url: url, timeoutInterval: 20)
            request.setValue("image/*", forHTTPHeaderField: "Accept")
            guard let (data, response) = try? await URLSession.shared.data(for: request),
                  (response as? HTTPURLResponse)?.statusCode == 200,
                  let image = Self.decode(data) else { return nil }
            try? data.write(to: file, options: .atomic)
            return image
        }
        inflight[key] = task
        let image = await task.value
        inflight[key] = nil
        if let image {
            memory.setObject(image, forKey: key as NSString, cost: image.cgImage.map { $0.bytesPerRow * $0.height } ?? 0)
        }
        return image
    }

    private static func fileName(for key: String) -> String {
        let hash = key.unicodeScalars.reduce(into: UInt64(5381)) { result, scalar in
            result = (result &* 33) &+ UInt64(scalar.value)
        }
        return String(hash, radix: 16) + ".img"
    }

    private static func decode(_ data: Data) -> UIImage? {
        guard let source = CGImageSourceCreateWithData(data as CFData, nil) else { return nil }
        let options: [CFString: Any] = [
            kCGImageSourceCreateThumbnailFromImageAlways: true,
            kCGImageSourceThumbnailMaxPixelSize: 900,
            kCGImageSourceCreateThumbnailWithTransform: true
        ]
        guard let cgImage = CGImageSourceCreateThumbnailAtIndex(source, 0, options as CFDictionary) else { return nil }
        return UIImage(cgImage: cgImage)
    }
}
