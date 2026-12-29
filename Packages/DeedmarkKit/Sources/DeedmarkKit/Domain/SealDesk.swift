import AppIntents
import MultivitaminSupport
import SwiftUI

struct Evidence: Identifiable, Sendable, Hashable {
    enum Kind: String, Sendable { case messageThread, photoAsset, publicPost, agentTaskReport }
    let id: String
    let kind: Kind
    let witness: String
    let record: String
    let publicSource: Bool

    static let stones = Self(id: "kiyomizu", kind: .photoAsset, witness: "Aiko Tanaka",
                             record: "Dawn checklist · gate to third landing swept, photo K-71", publicSource: false)
    static let thread = Self(id: "lyon", kind: .messageThread, witness: "Émile Renaud",
                             record: "Camille and Émile tested the repaired wrist joint at curtain call.", publicSource: false)
    static let silt = Self(id: "accra", kind: .agentTaskReport, witness: "Kwame Mensah",
                           record: "Crew logged three cleared culverts in report A-12.", publicSource: true)
    static let kiln = Self(id: "oaxaca", kind: .publicPost, witness: "Yaretzi Morales",
                           record: "Kiln post 47 credits the guild for the second firing.", publicSource: true)
    static let panel = Self(id: "mapo", kind: .publicPost, witness: "Ji-woo Park",
                            record: "Panel 7 cleanup passed the night desk.", publicSource: true)
    static let ferry = Self(id: "wellington", kind: .photoAsset, witness: "Aroha Tamati",
                            record: "Ferry log W-32 shows a mended boarding rail.", publicSource: false)
    static let blade = Self(id: "hellisheidi", kind: .agentTaskReport, witness: "Sigríður Jónsdóttir",
                            record: "Blade 19 passed inspection after both welds.", publicSource: true)
    static let all = [stones, thread, blade, silt, kiln, panel, ferry]
}

enum SealGrade: String, AppEnum {
    case witness, merit, distinction
    static let typeDisplayRepresentation = TypeDisplayRepresentation(name: "Seal grade")
    static let caseDisplayRepresentations: [Self: DisplayRepresentation] = [
        .witness: "Witnessed", .merit: "Merit", .distinction: "Distinction"
    ]
}

struct Certificate: Identifiable, Sendable, Equatable {
    let id: String
    let evidence: Evidence
    let grade: SealGrade
    let citation: String
    let published: Bool
    var revocation: String?
    var isPublic: Bool { published && revocation == nil && evidence.publicSource }
    var summary: String { "\(evidence.witness) · \(grade.rawValue) · \(citation)" }
}

@MainActor @Observable
final class SealDesk {
    static let shared = SealDesk()
    private(set) var seals: [Certificate] = []
    var draft: Evidence?

    @discardableResult
    func issue(_ evidence: Evidence, grade: SealGrade, citation: String, publish: Bool = false) throws -> Certificate {
        guard !citation.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            throw DeskError("Describe the deed before sealing it.")
        }
        guard !publish || evidence.publicSource else { throw DeskError("Private evidence stays in the workshop.") }
        if let current = active(for: evidence) {
            guard current.citation == citation, current.grade == grade, current.published == publish else {
                throw DeskError("Revoke the current certificate before issuing a different one.")
            }
            return current
        }
        let seal = Certificate(id: "\(evidence.id)-\(seals.count + 1)", evidence: evidence,
                               grade: grade, citation: citation, published: publish)
        seals.append(seal)
        draft = nil
        return seal
    }

    func active(for evidence: Evidence) -> Certificate? {
        seals.first { $0.evidence == evidence && $0.revocation == nil }
    }

    func revoke(_ id: String, because reason: String) throws {
        guard let index = seals.firstIndex(where: { $0.id == id && $0.revocation == nil }),
              !reason.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            throw DeskError("Supply a reason and an active seal.")
        }
        seals[index].revocation = reason
    }
}

struct SealArchive: View {
    @State private var desk = SealDesk.shared
    @State private var evidence = Evidence.stones
    @State private var grade = SealGrade.merit
    @State private var citation = "For clearing the path before the gates opened"
    @State private var publish = false
    @State private var review = false
    @State private var revoking: Certificate?
    @State private var reason = ""
    @State private var status = ""

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Picker("Evidence", selection: $evidence) {
                ForEach(Evidence.all) { Text("\($0.id.capitalized) · \($0.witness)").tag($0) }
            }
            Label(evidence.kind.rawValue, systemImage: "doc.text.magnifyingglass").foregroundStyle(.secondary)
            Text(evidence.record)
            Picker("Grade", selection: $grade) {
                ForEach(SealGrade.allCases, id: \.self) { Text($0.rawValue.capitalized).tag($0) }
            }.pickerStyle(.segmented)
            TextField("Citation", text: $citation, axis: .vertical).textFieldStyle(.roundedBorder)
            if evidence.publicSource { Toggle("Include in public register", isOn: $publish) }
            Button("Review certificate") { review = true }.buttonStyle(.borderedProminent)
                .disabled(citation.isEmpty || desk.active(for: evidence) != nil)
            Text(status).foregroundStyle(.secondary)
            Divider()
            Text("Register").font(.title2.bold())
            ForEach(desk.seals.reversed()) { seal in
                Text(seal.summary).strikethrough(seal.revocation != nil)
                if let reason = seal.revocation {
                    Text("Revoked · \(reason)").foregroundStyle(.secondary)
                } else {
                    HStack {
                        Text(seal.isPublic ? "Public" : "Workshop only")
                        Spacer()
                        Button("Revoke", role: .destructive) { revoking = seal }
                    }
                }
            }
        }
        .onChange(of: evidence) { citation = evidence.record; publish = false; status = "" }
        .confirmationDialog("Seal for \(evidence.witness)?", isPresented: $review, titleVisibility: .visible) {
            Button("Seal certificate") {
                do { status = try desk.issue(evidence, grade: grade, citation: citation, publish: publish).id }
                catch { status = error.localizedDescription }
            }
        } message: { Text(citation) }
        .alert("Revoke this certificate?", isPresented: Binding(
            get: { revoking != nil }, set: { if !$0 { revoking = nil } }
        ), presenting: revoking) { seal in
            TextField("Reason", text: $reason)
            Button("Revoke", role: .destructive) {
                do { try desk.revoke(seal.id, because: reason); reason = "" }
                catch { status = error.localizedDescription }
            }
            Button("Cancel", role: .cancel) {}
        }
    }
}
