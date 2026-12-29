import AppIntents
import MultivitaminCatalog
import MultivitaminSupport
import SwiftUI

public struct HashpurseIntents: AppIntentsPackage {}

public enum HashpurseKit {
    public static let megaApp: MegaAppID = .hashpurse
    public static let displayName = "Hashpurse"

    @MainActor public static func rootView() -> some View {
        DeskReader(displayName, host: megaApp, systemImage: "point.3.connected.trianglepath.dotted", lessons: lessons) {
            PayoutRail()
        }
    }
}
