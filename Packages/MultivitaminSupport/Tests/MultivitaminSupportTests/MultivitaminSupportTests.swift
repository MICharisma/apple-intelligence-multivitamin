import Testing
@testable import MultivitaminSupport

@Test func amountsStayInRange() throws {
    #expect(try LessonInput("80").positiveAmount() == 80)
    for invalid in ["", "0", "-1", "0.3", "10001", "1e5"] {
        #expect(throws: DeskError.self) { try LessonInput(invalid).positiveAmount() }
    }
}
