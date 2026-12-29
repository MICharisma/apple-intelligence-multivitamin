import Foundation
import MultivitaminSupport
import Testing
@testable import PaintedBenchKit

@MainActor @Test func thresholdUsesTheWholeRubric() throws {
    let desk = CritiqueDesk()
    #expect(throws: DeskError.self) { try desk.assess(.plate, marks: [80, 101, 75], reason: "Burr") }
    #expect(throws: DeskError.self) { try desk.assess(.plate, marks: [92], reason: "Burr") }
    let lower = try desk.assess(.plate, marks: [85, 85, 84], reason: Work.plate.observation)
    let higher = try desk.assess(.panel, marks: [90, 85, 80], reason: Work.panel.observation)
    #expect(!lower.canNominate)
    #expect(higher.canNominate)
    #expect(desk.ranked == [higher, lower])
    #expect(higher.summary.contains("Framing 90"))
}
