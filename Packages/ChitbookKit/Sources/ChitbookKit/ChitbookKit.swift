import AppIntents
import MultivitaminCatalog
import MultivitaminSupport
import SwiftUI

public struct ChitbookIntents: AppIntentsPackage {}

public enum ChitbookKit {
    public static let megaApp: MegaAppID = .chitbook
    public static let displayName = "Chitbook"

    @MainActor public static func rootView() -> some View {
        DeskReader(displayName, host: megaApp, systemImage: "book.closed", lessons: lessons) {
            WorkshopBook()
        }
    }
}
