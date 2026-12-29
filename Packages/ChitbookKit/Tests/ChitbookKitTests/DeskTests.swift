import Foundation
import MultivitaminSupport
import Testing
@testable import ChitbookKit

@MainActor @Test func noCrossDeskMatchingOrDoubleClose() throws {
    let book = Ledger()
    try book.post(-3, at: .mill, note: "Wash")
    let mark = try #require(book.open(at: .mill).first)
    #expect(throws: DeskError.self) { try book.settle(mark.id, against: "morning") }
    try book.reverse(mark)
    #expect(book.balance(at: .mill) == 0)
    #expect(throws: DeskError.self) { try book.reverse(mark) }
    _ = try book.settle("card-1", against: "card-2")
    #expect(book.open(at: .shearing).isEmpty)
    #expect(throws: DeskError.self) { try book.settle("card-2", against: "card-1") }
    #expect(throws: DeskError.self) { try book.post(0, at: .mill, note: "Blank") }
}
