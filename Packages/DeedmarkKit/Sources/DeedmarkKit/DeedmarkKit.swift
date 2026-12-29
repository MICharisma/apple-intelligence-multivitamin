import AppIntents
import MultivitaminCatalog
import MultivitaminSupport
import SwiftUI

public struct DeedmarkIntents: AppIntentsPackage {}

public enum DeedmarkKit {
    public static let megaApp: MegaAppID = .deedmark
    public static let displayName = "Deedmark"

    @MainActor public static func rootView() -> some View {
        DeskReader(displayName, host: megaApp, systemImage: "seal", lessons: lessons) {
            SealArchive()
        }
    }
}
