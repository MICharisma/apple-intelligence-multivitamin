import AppIntents
import MultivitaminCatalog
import MultivitaminSupport
import SwiftUI

public struct HonorariumIntents: AppIntentsPackage {}

public enum HonorariumKit {
    public static let megaApp: MegaAppID = .honorarium
    public static let displayName = "Honorarium"

    @MainActor public static func rootView() -> some View {
        DeskReader(displayName, host: megaApp, systemImage: "ticket", lessons: lessons) {
            HonorariumCounter()
        }
    }
}
