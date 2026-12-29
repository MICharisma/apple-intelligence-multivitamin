import AppIntents
import MultivitaminCatalog
import MultivitaminSupport
import SwiftUI

public struct PaintedBenchIntents: AppIntentsPackage {}

public enum PaintedBenchKit {
    public static let megaApp: MegaAppID = .paintedBench
    public static let displayName = "Painted Bench"

    @MainActor public static func rootView() -> some View {
        DeskReader(displayName, host: megaApp, systemImage: "paintpalette", lessons: lessons) {
            BenchReview()
        }
    }
}
