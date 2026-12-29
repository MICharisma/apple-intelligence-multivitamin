import AppIntents
import MultivitaminSupport
import SwiftUI

enum Medium: String, AppEnum {
    case print, panel, arrangement, product, architecture

    static let typeDisplayRepresentation = TypeDisplayRepresentation(name: "Medium")
    static let caseDisplayRepresentations: [Self: DisplayRepresentation] = [
        .print: "Print", .panel: "Panel", .arrangement: "Arrangement",
        .product: "Product concept", .architecture: "Architecture brief"
    ]

    var criteria: [String] {
        switch self {
        case .print: ["Line", "Burr", "Plate tone"]
        case .panel: ["Framing", "Gaze", "Pacing"]
        case .arrangement: ["Pulse", "Timbre", "Space"]
        case .product: ["Use", "Repair", "Clarity"]
        case .architecture: ["Access", "Light", "Scale"]
        }
    }
}

struct Work: Identifiable, Hashable, Sendable {
    let id: String
    let title: String
    let medium: Medium
    let observation: String

    static let plate = Work(id: "ALB-441", title: "Albertina, fourth impression", medium: .print,
                            observation: "The burr fades near the right edge. Crosshatching still holds the sky.")
    static let panel = Work(id: "MAP-7", title: "Mapo, panel seven", medium: .panel,
                            observation: "The empty lower stair delays the look back at the door.")
    static let highlife = Work(id: "DS-28", title: "Late room, District Six", medium: .arrangement,
                               observation: "The horns leave a beat of air after each guitar answer.")
    static let poster = Work(id: "PAL-3", title: "Palermo festival triptych", medium: .print,
                             observation: "The middle poster repeats the curl in reverse, in two inks.")
    static let hinge = Work(id: "LYO-4", title: "Marionette wrist", medium: .product,
                            observation: "Two thumb screws let the stagehand change the cord in the dark.")
    static let gallery = Work(id: "WEL-8", title: "Harbour gallery", medium: .architecture,
                              observation: "A low ramp leads from the ferry to a band of reflected light.")
    static let all = [plate, panel, highlife, poster, hinge, gallery]
}

struct ScoreCard: Identifiable, Equatable, Sendable {
    let work: Work
    let marks: [Int]
    let reason: String
    var id: String { work.id }
    var mean: Int { marks.reduce(0, +) / marks.count }
    var canNominate: Bool { mean >= 85 }
    var summary: String {
        let rubric = zip(work.medium.criteria, marks).map { "\($0) \($1)" }.joined(separator: ", ")
        return "\(work.title) · \(mean)/100\n\(rubric)\n\(reason)"
    }

    init(_ work: Work, marks: [Int], reason: String) throws {
        guard marks.count == work.medium.criteria.count, marks.allSatisfy({ (0...100).contains($0) }),
              !reason.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            throw DeskError("Give a reason and one mark from 0 to 100 for each criterion.")
        }
        self.work = work
        self.marks = marks
        self.reason = reason
    }
}

@MainActor @Observable
final class CritiqueDesk {
    static let shared = CritiqueDesk()
    var current = Work.plate
    private(set) var cards: [String: ScoreCard] = [:]
    var ranked: [ScoreCard] {
        cards.values.sorted { $0.mean == $1.mean ? $0.id < $1.id : $0.mean > $1.mean }
    }

    @discardableResult
    func assess(_ work: Work, marks: [Int], reason: String) throws -> ScoreCard {
        let card = try ScoreCard(work, marks: marks, reason: reason)
        cards[work.id] = card
        return card
    }
}

struct BenchReview: View {
    @State private var desk = CritiqueDesk.shared
    @State private var marks = [88.0, 74.0, 91.0]
    @State private var reason = Work.plate.observation
    @State private var status = ""

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Picker("Work", selection: $desk.current) {
                ForEach(Work.all) { Text($0.title).tag($0) }
            }
            Text(desk.current.medium.rawValue.capitalized).font(.title2.bold())
            ForEach(Array(desk.current.medium.criteria.enumerated()), id: \.offset) { i, label in
                LabeledContent(label, value: "\(Int(marks[i])) / 100").monospacedDigit()
                Slider(value: $marks[i], in: 0...100, step: 1).accessibilityLabel(label)
            }
            TextField("What did you notice?", text: $reason, axis: .vertical)
                .textFieldStyle(.roundedBorder).lineLimit(2...6)
            Button("Save critique") {
                do {
                    let card = try desk.assess(desk.current, marks: marks.map(Int.init), reason: reason)
                    status = card.canNominate ? "Eligible for a Deedmark nomination." : "Saved to the bench."
                } catch { status = error.localizedDescription }
            }.buttonStyle(.borderedProminent)
            Text(status).foregroundStyle(.secondary)
            Divider()
            Text("Ranked critiques").font(.headline)
            ForEach(desk.ranked) { card in
                Text(card.summary).textSelection(.enabled)
                if card.canNominate { Label("Seal candidate", systemImage: "seal") }
            }
        }
        .onChange(of: desk.current, initial: true) {
            let saved = desk.cards[desk.current.id]
            reason = saved?.reason ?? desk.current.observation
            marks = saved?.marks.map(Double.init) ?? [88, 74, 91]
            status = ""
        }
    }
}
