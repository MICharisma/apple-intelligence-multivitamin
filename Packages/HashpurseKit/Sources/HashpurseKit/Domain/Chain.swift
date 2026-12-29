import AppIntents
import MultivitaminSupport

public enum ChainID: String, AppEnum, Codable {
    case ethereum, base, solana, bitcoin, lightning

    public static let typeDisplayRepresentation = TypeDisplayRepresentation(name: "Simulated chain")
    public static let caseDisplayRepresentations: [Self: DisplayRepresentation] = [
        .ethereum: "Ethereum", .base: "Base", .solana: "Solana", .bitcoin: "Bitcoin", .lightning: "Lightning"
    ]

    var family: String { self == .ethereum || self == .base ? "EVM" : rawValue.capitalized }
    var unit: String {
        switch self {
        case .ethereum, .base: "wei"
        case .solana: "lamports"
        case .bitcoin, .lightning: "sats"
        }
    }

    var quote: FeeQuote {
        switch self {
        case .ethereum: FeeQuote(self, "gas", 420_000_000_000_000, .blocks(12))
        case .base: FeeQuote(self, "L2", 6_000_000_000, .blocks(10))
        case .solana: FeeQuote(self, "priority", 5_000, .slots(32))
        case .bitcoin: FeeQuote(self, "miner", 260, .blocks(2))
        case .lightning: FeeQuote(self, "routing", 1_500, .invoice(40))
        }
    }
}

enum ConfirmationPolicy: Equatable, Sendable {
    case blocks(Int), slots(Int), invoice(Int)
    var label: String {
        switch self {
        case .blocks(let depth): "\(depth) blocks"
        case .slots(let depth): "\(depth) slots"
        case .invoice(let expiry): "preimage before tick \(expiry)"
        }
    }
}

struct FeeQuote: Equatable, Sendable {
    let chain: ChainID
    let market: String
    let fee: Int64
    let policy: ConfirmationPolicy
    var summary: String {
        "\(chain.rawValue.capitalized) · \(market) \(fee) \(chain == .lightning ? "msats" : chain.unit) · \(policy.label)"
    }
    init(_ chain: ChainID, _ market: String, _ fee: Int64, _ policy: ConfirmationPolicy) {
        self.chain = chain
        self.market = market
        self.fee = fee
        self.policy = policy
    }
}

struct ChainAddress: Hashable, Identifiable, Sendable {
    let chain: ChainID
    let nickname: String
    var id: String { "\(chain.rawValue):sim-\(nickname)" }
}

struct SplitLeg: Identifiable, Equatable, Sendable {
    let address: ChainAddress
    let units: Int64
    var id: String { address.id }
    var chain: ChainID { address.chain }
    var line: String { "\(address.nickname) · \(units) \(chain.unit) · \(chain.quote.summary)" }

    init(_ chain: ChainID, _ name: String, _ units: Int64) {
        address = ChainAddress(chain: chain, nickname: name)
        self.units = units
    }
}

struct Bounty: Identifiable, Equatable, Sendable {
    let id: String
    let title: String
    let releaser: String
    let funding: SplitLeg
    let legs: [SplitLeg]
    var confirmation: String {
        (["\(title) · simulated escrow", funding.line] + legs.map(\.line)).joined(separator: "\n")
    }

    static let blade = Self(
        id: "bounty.hellisheidi.blade-19", title: "Hellisheiði blade repair", releaser: "Sigríður",
        funding: SplitLeg(.base, "heli-blade-19", 80_000_000_000_000_000),
        legs: [SplitLeg(.ethereum, "inspector", 20_000_000_000_000_000),
               SplitLeg(.solana, "north-welder", 18_000_000), SplitLeg(.solana, "south-welder", 18_000_000)])
    static let mapo = Self(
        id: "bounty.mapo.panel-cleanup-7", title: "Panel 7 cleanup", releaser: "Ji-woo",
        funding: SplitLeg(.solana, "mapo-escrow", 25_000_000),
        legs: [SplitLeg(.solana, "cleaner", 12_500_000), SplitLeg(.lightning, "letterer", 15_000),
               SplitLeg(.base, "inker", 10_000_000_000_000_000)])
    static let festival = Self(
        id: "bounty.palermo.festival-tip", title: "Palermo print festival", releaser: "Lucía",
        funding: SplitLeg(.ethereum, "palermo", 50_000_000_000_000_003),
        legs: (1...5).map { SplitLeg(.base, "printer-\($0)", 10_000_000_000_000_000) })
    static let ferry = Self(
        id: "tip.wellington", title: "Wellington ferry", releaser: "Aroha",
        funding: SplitLeg(.base, "ferry-pool", 2_000_000_000_000_000),
        legs: [SplitLeg(.lightning, "ferry-crew", 7_500)])
    static let radio = Self(
        id: "tip.lagos", title: "Lagos radio", releaser: "Adaeze",
        funding: SplitLeg(.lightning, "listener", 8_000),
        legs: [SplitLeg(.base, "day-host", 4_000_000_000_000), SplitLeg(.base, "night-host", 4_000_000_000_000)])
    static let loom = Self(
        id: "bounty.chiangmai.loom-2", title: "Chiang Mai loom repair", releaser: "Siriwan",
        funding: SplitLeg(.solana, "loom", 14_000_000), legs: [SplitLeg(.solana, "shuttle", 14_000_000)])
    static let patch = Self(
        id: "bounty.tallinn.firmware-8", title: "Tallinn patch", releaser: "Liis",
        funding: SplitLeg(.ethereum, "firmware", 9_000_000_000_000_000),
        legs: [SplitLeg(.base, "reviewer", 9_000_000_000_000_000)])
    static let all = [blade, mapo, festival, ferry, radio, loom, patch]
    static let destinations = all.flatMap(\.legs)
}
