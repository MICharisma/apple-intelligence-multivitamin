import Foundation
import ImageIO

extension LessonInput {
    public func photo(_ index: Int = 0) throws -> CGImage {
        let options: [CFString: Any] = [
            kCGImageSourceCreateThumbnailFromImageAlways: true,
            kCGImageSourceCreateThumbnailWithTransform: true,
            kCGImageSourceThumbnailMaxPixelSize: 1024
        ]
        guard images.indices.contains(index),
              let source = CGImageSourceCreateWithData(images[index] as CFData, nil),
              let image = CGImageSourceCreateThumbnailAtIndex(source, 0, options as CFDictionary) else {
            throw DeskError("Select a readable image for slot \(index + 1).")
        }
        return image
    }
}
