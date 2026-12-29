import Foundation

/// Stable mega-app identifiers used by the Multivitamin catalog and HOST pointers.
public struct MegaAppID: RawRepresentable, Hashable, Sendable, Codable {
    public let rawValue: String

    public init(rawValue: String) {
        self.rawValue = rawValue
    }

    public static let honorarium = MegaAppID(rawValue: "honorarium")
    public static let hashpurse = MegaAppID(rawValue: "hashpurse")
    public static let chitbook = MegaAppID(rawValue: "chitbook")
    public static let deedmark = MegaAppID(rawValue: "deedmark")
    public static let paintedBench = MegaAppID(rawValue: "painted-bench")

    public static let all: [MegaAppID] = [
        .honorarium, .hashpurse, .chitbook, .deedmark, .paintedBench,
    ]
}

/// Scaffold anchor for shared catalog / transfer DTO types (filled as features bottle).
public enum MultivitaminCatalogAnchor {
    public static let theme = "compensation"
    public static let repo = "MICharisma/apple-intelligence-multivitamin"
}
