import CoreTransferable
import Foundation
import UniformTypeIdentifiers

/// The share sheet carries evidence between apps. The receiving desk must still
/// resolve an entitlement, approve a payment or issue its own certificate.
public struct DeskHandoff: Codable, Sendable, Equatable, Transferable {
    public enum Kind: String, Codable, Sendable, CaseIterable {
        case entitlement, offering, remainder, bounty, settlement, credit, seal
        case evidence, score, rubric, membership, iou, comparison, bridge

        public var route: (from: MegaAppID, to: MegaAppID) {
            switch self {
            case .entitlement: (.honorarium, .deedmark)
            case .offering: (.honorarium, .paintedBench)
            case .remainder: (.hashpurse, .chitbook)
            case .bounty: (.hashpurse, .hashpurse)
            case .bridge: (.chitbook, .hashpurse)
            case .settlement, .credit, .iou: (.chitbook, .chitbook)
            case .seal: (.deedmark, .hashpurse)
            case .evidence: (.deedmark, .deedmark)
            case .score: (.paintedBench, .deedmark)
            case .rubric: (.paintedBench, .honorarium)
            case .membership: (.honorarium, .honorarium)
            case .comparison: (.paintedBench, .paintedBench)
            }
        }
    }

    public let version: Int
    public let kind: Kind
    public let reference: String
    public let issuer: MegaAppID
    public let recipient: MegaAppID
    public let fields: [String: String]

    public init(_ kind: Kind, reference: String, from issuer: MegaAppID, to recipient: MegaAppID,
                fields: [String: String]) {
        version = 1
        self.kind = kind
        self.reference = reference
        self.issuer = issuer
        self.recipient = recipient
        self.fields = fields
    }

    public func validate(for desk: MegaAppID) throws {
        guard version == 1, recipient == desk, kind.route.from == issuer, kind.route.to == desk,
              !reference.isEmpty, !reference.contains("/"), !fields.isEmpty else { throw HandoffError.wrongDesk }
        if kind == .score {
            guard let score = Int(fields["score"] ?? ""), (85...100).contains(score) else { throw HandoffError.ineligible }
        }
    }

    public func jsonText() throws -> String {
        try validate(for: recipient)
        return String(decoding: try data(), as: UTF8.self)
    }

    public func data() throws -> Data {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        return try encoder.encode(self)
    }

    public static var transferRepresentation: some TransferRepresentation {
        CodableRepresentation(contentType: .json)
            .suggestedFileName { "\($0.kind.rawValue)-\($0.reference).json" }
    }
}

public enum HandoffError: LocalizedError {
    case wrongDesk, ineligible

    public var errorDescription: String? {
        switch self {
        case .wrongDesk: "This handoff belongs to a different desk or format."
        case .ineligible: "A Painted Bench score of 85 or more is required for a seal nomination."
        }
    }
}
