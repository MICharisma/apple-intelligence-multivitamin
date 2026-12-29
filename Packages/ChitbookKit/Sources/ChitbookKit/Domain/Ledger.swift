import AppIntents
import MultivitaminSupport
import SwiftUI

struct Workshop: Identifiable, Hashable, Sendable {
    let id: String
    let name: String
    let unit: String
    let neighbor: String

    static let mill = Workshop(id: "fabriano", name: "Fabriano Mill", unit: "sheets", neighbor: "Chiara Fioravanti")
    static let printRoom = Workshop(id: "tbilisi", name: "Vera Print Room", unit: "hours", neighbor: "Oliwia Wróbel")
    static let shearing = Workshop(id: "lucanas", name: "Lucanas Shearing Nail", unit: "cards", neighbor: "Marisol Quispe")
    static let bite = Workshop(id: "haarlem", name: "Haarlem Bite Bench", unit: "baths", neighbor: "Bram Visser")
    static let scour = Workshop(id: "arequipa", name: "Arequipa Scour Shed", unit: "kilos", neighbor: "Sofía Huamán")
    static let still = Workshop(id: "qamsar", name: "Qamsar Still House", unit: "cooks", neighbor: "Parisa Karimi")
    static let shawl = Workshop(id: "la-paz", name: "La Paz Shawl Counter", unit: "marks", neighbor: "Elena Mamani")
    static let spruce = Workshop(id: "champagnole", name: "Champagnole Spruce Yard", unit: "boards", neighbor: "Luc Morel")
    static let all = [mill, printRoom, shearing, bite, scour, still, shawl, spruce]
}

struct Chit: Identifiable, Equatable, Sendable {
    let id: String
    let workshop: Workshop
    let amount: Int
    let note: String
    var closed = false
    var line: String { "\(amount > 0 ? "+" : "")\(amount) \(workshop.unit) · \(note)" }
}

@MainActor @Observable
final class Ledger {
    static let shared = Ledger()
    private(set) var book = [
        Chit(id: "card-1", workshop: .shearing, amount: 2, note: "Second card, morning"),
        Chit(id: "card-2", workshop: .shearing, amount: -2, note: "Second card, evening"),
        Chit(id: "copper-1", workshop: .still, amount: 4, note: "First draw"),
        Chit(id: "copper-2", workshop: .still, amount: -4, note: "Cooling shift"),
        Chit(id: "morning", workshop: .bite, amount: 3, note: "Morning baths"),
        Chit(id: "alpaca", workshop: .scour, amount: 14, note: "First rinse"),
    ]

    func open(at desk: Workshop) -> [Chit] { book.filter { $0.workshop == desk && !$0.closed } }
    func balance(at desk: Workshop) -> Int { open(at: desk).reduce(0) { $0 + $1.amount } }

    @discardableResult
    func post(_ amount: Int, at desk: Workshop, note: String) throws -> Int {
        guard (-10_000...10_000).contains(amount), amount != 0 else {
            throw DeskError("Write a nonzero amount up to 10,000 \(desk.unit).")
        }
        book.append(Chit(id: UUID().uuidString, workshop: desk, amount: amount, note: note))
        return balance(at: desk)
    }

    func settle(_ first: String, against second: String) throws -> String {
        guard first != second, let a = book.firstIndex(where: { $0.id == first }),
              let b = book.firstIndex(where: { $0.id == second }),
              book[a].workshop == book[b].workshop, book[a].amount == -book[b].amount,
              !book[a].closed, !book[b].closed else {
            throw DeskError("Choose two open, opposite marks at the same workshop.")
        }
        book[a].closed = true
        book[b].closed = true
        return "Matched \(abs(book[a].amount)) \(book[a].workshop.unit) for \(book[a].workshop.neighbor)."
    }

    func reverse(_ entry: Chit) throws {
        guard open(at: entry.workshop).contains(entry) else { throw DeskError("That mark is already closed.") }
        try post(-entry.amount, at: entry.workshop, note: "Reversal of \(entry.note)")
        _ = try settle(entry.id, against: book[book.count - 1].id)
    }
}

struct WorkshopBook: View {
    @State private var ledger = Ledger.shared
    @State private var desk = Workshop.mill
    @State private var units = 5
    @State private var note = ""
    @State private var message = ""

    private func record(_ quantity: Int) {
        do {
            try ledger.post(quantity, at: desk, note: note.isEmpty ? desk.neighbor : note)
            note = ""
            message = "Recorded for \(desk.neighbor)."
        } catch { message = error.localizedDescription }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Picker("Workshop", selection: $desk) {
                ForEach(Workshop.all) { Text($0.name).tag($0) }
            }
            LabeledContent(desk.neighbor, value: "\(ledger.balance(at: desk)) \(desk.unit)").font(.title3.bold())
            Stepper("\(units) \(desk.unit)", value: $units, in: 1...10_000)
            TextField("Shift or favor", text: $note).textFieldStyle(.roundedBorder)
            HStack {
                Button("Issue credit") { record(units) }.buttonStyle(.borderedProminent)
                Button("Record IOU") { record(-units) }.buttonStyle(.bordered)
            }
            Text(message).foregroundStyle(.secondary)
            Divider()
            ForEach(ledger.book.reversed().filter { $0.workshop == desk }) { mark in
                HStack {
                    Text(mark.line).strikethrough(mark.closed)
                    Spacer()
                    if !mark.closed {
                        if let other = ledger.open(at: desk).first(where: { $0.amount == -mark.amount }) {
                            Button("Match") {
                                do { message = try ledger.settle(mark.id, against: other.id) }
                                catch { message = error.localizedDescription }
                            }
                        }
                        Button("Reverse") {
                            do { try ledger.reverse(mark) } catch { message = error.localizedDescription }
                        }
                    }
                }
            }
        }
        .onChange(of: desk) { message = ""; note = "" }
    }
}
