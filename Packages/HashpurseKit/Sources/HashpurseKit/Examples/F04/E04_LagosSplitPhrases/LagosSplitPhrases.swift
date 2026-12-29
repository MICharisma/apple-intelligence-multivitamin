import AppIntents
import Foundation
import MultivitaminSupport

public enum RadioHost: String, AppEnum {
    case day, night
    public static let typeDisplayRepresentation = TypeDisplayRepresentation(name: "Host shift")
    public static let caseDisplayRepresentations: [Self: DisplayRepresentation] = [.day: "Day host", .night: "Night host"]
}

public struct ReadHostCut: AppIntent {
    public init() {}
    public static let title: LocalizedStringResource = "Read a Lagos host cut"
    // region: parameter-1
    // focus: var host: RadioHost
    @Parameter(title: "Shift", default: .day) public var host: RadioHost
    // endregion: parameter-1
    @Parameter(title: "Destination", default: .base) public var chain: ChainID

    public func perform() async throws -> some IntentResult & ReturnsValue<String> {
        // region: appshortcutphrase-2
        // focus: leg.chain == chain
        let leg = Bounty.radio.legs.first { leg in
            leg.chain == chain && leg.address.nickname.hasPrefix(host.rawValue)
        }
        // endregion: appshortcutphrase-2
        return .result(value: leg?.line ?? "No such destination on this split.")
    }
}

enum F04E04 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let action = ReadHostCut()
        action.host = .night
        action.chain = .base
        return try await action.perform().value ?? ""
    }
}
