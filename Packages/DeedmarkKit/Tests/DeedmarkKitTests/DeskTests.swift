import Foundation
import MultivitaminSupport
import Testing
@testable import DeedmarkKit

@MainActor @Test func privateSourcesNeverBecomePublic() throws {
    let desk = SealDesk()
    #expect(throws: DeskError.self) { try desk.issue(.thread, grade: .merit, citation: "Test", publish: true) }
    let seal = try desk.issue(.silt, grade: .merit, citation: "Crew 12", publish: true)
    #expect(seal.isPublic)
    #expect(try desk.issue(.silt, grade: .merit, citation: "Crew 12", publish: true) == seal)
    #expect(desk.seals.count == 1)
    #expect(throws: DeskError.self) { try desk.revoke(seal.id, because: "  ") }
    try desk.revoke(seal.id, because: "Duplicate log")
    #expect(desk.seals.filter(\.isPublic).isEmpty)
    #expect(desk.active(for: .silt) == nil)
    #expect(desk.seals.first?.revocation == "Duplicate log")
}
