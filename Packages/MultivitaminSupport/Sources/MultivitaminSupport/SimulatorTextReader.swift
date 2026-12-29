#if targetEnvironment(simulator)
import CoreGraphics
import FoundationModels
import Vision

/// The iOS Simulator SDK omits the Vision + Foundation Models OCRTool overlay.
/// Use a real Vision request on the selected image when building for that SDK.
public struct SimulatorTextReader: Tool {
    public var description: String { "Recognize the text on the provided photo." }
    public let photo: CGImage

    public init(photo: CGImage) { self.photo = photo }

    @Generable public struct Arguments { public var label: String }

    public func call(arguments: Arguments) async throws -> String {
        let text = try await RecognizeTextRequest().perform(on: photo)
        return text.compactMap { $0.topCandidates(1).first?.string }.joined(separator: "\n")
    }
}
#endif
