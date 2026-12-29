import MultivitaminSupport
import SwiftUI

enum RailState: String, Sendable { case pending, confirmed, expired }

struct Transfer: Identifiable, Equatable, Sendable {
    let id: String
    let bounty: String
    let leg: SplitLeg
    let started: Int
    var state = RailState.pending
}

protocol ChainAdapter {
    var chain: ChainID { get }
    var entries: [Transfer] { get }
    mutating func submit(_ transfer: Transfer) throws
    mutating func advance(to tick: Int)
}

struct SimulatedRail: ChainAdapter {
    let chain: ChainID
    private(set) var entries: [Transfer] = []

    mutating func submit(_ transfer: Transfer) throws {
        guard transfer.leg.chain == chain, transfer.leg.units > 0,
              !entries.contains(where: { $0.id == transfer.id }) else {
            throw DeskError("Check the simulator chain, amount and transfer reference.")
        }
        entries.append(transfer)
    }

    mutating func advance(to tick: Int) {
        for i in entries.indices where entries[i].state == .pending {
            let age = tick - entries[i].started
            switch chain.quote.policy {
            case .blocks(let n), .slots(let n):
                if age >= n { entries[i].state = .confirmed }
            case .invoice(let expiry):
                if age >= expiry { entries[i].state = .expired }
            }
        }
    }

    mutating func reveal(_ id: String) throws {
        guard chain == .lightning, let i = entries.firstIndex(where: { $0.id == id && $0.state == .pending }) else {
            throw DeskError("Only an open Lightning invoice accepts a preimage.")
        }
        entries[i].state = .confirmed
    }
}

@MainActor @Observable
final class Purse {
    static let shared = Purse()
    private(set) var tick = 0
    private(set) var rails = Dictionary(uniqueKeysWithValues: ChainID.allCases.map { ($0, SimulatedRail(chain: $0)) })
    private(set) var posted: [String: Bounty] = [:]
    private(set) var released = Set<String>()
    private(set) var remainder: Int64 = 0
    var selected = Bounty.blade.id
    var entries: [Transfer] { ChainID.allCases.flatMap { rails[$0]?.entries ?? [] } }

    @discardableResult
    func post(_ plan: Bounty) throws -> String {
        guard Bounty.all.contains(plan), !released.contains(plan.id) else {
            throw DeskError("Choose an unreleased fixture from the desk.")
        }
        posted[plan.id] = plan
        selected = plan.id
        return plan.confirmation
    }

    @discardableResult
    func release(_ plan: Bounty, by signer: String) throws -> String {
        guard posted[plan.id] == plan, plan.releaser == signer, !released.contains(plan.id) else {
            throw DeskError("A posted hold and its named releaser are required. Check the rail for prior releases.")
        }
        // Stage every leg before changing a rail. The fixture supplies amounts
        // in each destination's own unit. There is no exchange-rate arithmetic.
        var next = rails
        for leg in [plan.funding] + plan.legs {
            let transfer = Transfer(id: "sim/\(plan.id)/\(leg.id)", bounty: plan.id, leg: leg, started: tick)
            try next[leg.chain]?.submit(transfer)
        }
        rails = next
        released.insert(plan.id)
        if plan == .festival { remainder = plan.funding.units % Int64(plan.legs.count) }
        return "\(plan.title) · \(plan.legs.count) simulated payouts pending at tick \(tick)."
    }

    func advance() throws {
        tick += 1
        for chain in ChainID.allCases { rails[chain]?.advance(to: tick) }
        guard let expired = entries.first(where: {
            $0.bounty == Bounty.ferry.id && $0.state == .expired
        }), !entries.contains(where: { $0.bounty == Bounty.ferry.id && $0.leg.chain == .bitcoin }) else { return }
        let alternate = SplitLeg(.bitcoin, "crew-fallback", expired.leg.units)
        try rails[.bitcoin]?.submit(Transfer(id: "sim/ferry/bitcoin-fallback", bounty: expired.bounty,
                                             leg: alternate, started: tick))
    }

    func reveal(_ invoice: String) throws { try rails[.lightning]?.reveal(invoice) }

    func isSettled(_ plan: Bounty) -> Bool {
        let rows = entries.filter { $0.bounty == plan.id }
        guard released.contains(plan.id) else { return false }
        return rows.allSatisfy { row in
            row.state == .confirmed || (row.state == .expired && plan == .ferry &&
                rows.contains { $0.leg.chain == .bitcoin && $0.state == .confirmed })
        }
    }
}

struct PayoutRail: View {
    enum Page: String, CaseIterable { case desk = "Desk", splits = "Splits", rail = "Rail", wallets = "Wallets" }
    @State private var purse = Purse.shared
    @State private var page = Page.desk
    @State private var confirming = false
    @State private var message = ""

    var plan: Bounty { Bounty.all.first { $0.id == purse.selected } ?? .blade }

    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            Label("Local simulator · tick \(purse.tick)", systemImage: "clock").font(.headline)
            Picker("Purse", selection: $page) {
                ForEach(Page.allCases, id: \.self) { Text($0.rawValue).tag($0) }
            }.pickerStyle(.segmented)
            Picker("Bounty", selection: $purse.selected) {
                ForEach(Bounty.all) { Text($0.title).tag($0.id) }
            }
            switch page {
            case .desk:
                Text("Funding").font(.headline)
                Text(plan.funding.line)
                Button("Post hold") {
                    do { try purse.post(plan); page = .splits }
                    catch { message = error.localizedDescription }
                }.disabled(purse.posted[plan.id] != nil)
                if purse.remainder != 0 { Text("Palermo · \(purse.remainder) wei held for a chit") }
            case .splits:
                ForEach(plan.legs) { leg in Text(leg.line) }
                Button("Review as \(plan.releaser)") { confirming = true }
                    .disabled(purse.posted[plan.id] == nil || purse.released.contains(plan.id))
            case .rail:
                Button("Advance one tick") {
                    do { try purse.advance() } catch { message = error.localizedDescription }
                }
                if purse.isSettled(plan) { Label("Settled", systemImage: "checkmark.seal") }
                ForEach(purse.entries.filter { $0.bounty == plan.id }) { row in
                    LabeledContent(row.leg.address.nickname, value: "\(row.leg.chain.rawValue) · \(row.state.rawValue)")
                    if row.state == .pending && row.leg.chain == .lightning {
                        Button("Reveal simulated preimage") {
                            do { try purse.reveal(row.id) } catch { message = error.localizedDescription }
                        }
                    }
                }
            case .wallets:
                ForEach([plan.funding] + plan.legs) { leg in
                    LabeledContent(leg.address.id, value: leg.chain.family)
                }
            }
            Text(message).foregroundStyle(.secondary)
        }
        .buttonStyle(.bordered)
        .onChange(of: purse.selected) { message = "" }
        .alert("Release simulated escrow?", isPresented: $confirming) {
            Button("Keep hold", role: .cancel) {}
            Button("Release") {
                do {
                    message = try purse.release(plan, by: plan.releaser)
                    page = .rail
                } catch { message = error.localizedDescription }
            }
        } message: { Text(plan.confirmation) }
    }
}
