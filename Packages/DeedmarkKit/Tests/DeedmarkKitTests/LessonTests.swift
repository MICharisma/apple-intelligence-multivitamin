import Foundation
import MultivitaminCatalog
import MultivitaminSupport
import Testing
@testable import DeedmarkKit

@MainActor @Test func offlineWalkthroughs() async throws {
    let lessons = DeedmarkKit.lessons
    #expect(Set(lessons.map(\.id)).count == lessons.count)
    for lesson in lessons {
        guard [.sample, .preview, .share, .skill, .test, .recipe].contains(lesson.mode) else { continue }
        // The entitlement scenes require an Xcode StoreKit session.
        if ["F06E01", "F07E02", "F07E11"].contains(lesson.id) { continue }
        if lesson.id == "F06E07" {
            try SealDesk.shared.issue(.blade, grade: .merit, citation: "Both welds inspected")
        }
        do {
            let result = try await lesson.run(LessonInput(lesson.initial))
            #expect(!result.isEmpty, "No output for \(lesson.id)")
            if lesson.mode == .share {
                let record = try JSONDecoder().decode(DeskHandoff.self, from: Data(result.utf8))
                try record.validate(for: record.recipient)
                #expect(record.issuer == DeedmarkKit.megaApp)
            }
            if lesson.mode == .recipe {
                let root = URL(filePath: #filePath).deletingLastPathComponent()
                    .appending(path: "../../../../scripts/fm")
                let file = try String(contentsOf: root.appending(path: "\(lesson.id).zsh"), encoding: .utf8)
                #expect(result == file, "The recipe and the copy in the app differ.")
            }
            if lesson.mode == .skill {
                let header = try #require(result.split(separator: "\n").first { $0.hasPrefix("name: ") })
                let name = String(header.dropFirst(6))
                let root = URL(filePath: #filePath).deletingLastPathComponent()
                    .appending(path: "../../../../Apps/Deedmark/Skills.skillsbundle/Skills")
                let source = try String(contentsOf: root.appending(path: "\(name)/SKILL.md"), encoding: .utf8)
                #expect(source == result, "The app and Siri must show the same guidance for \(name).")
            }
        } catch {
            Issue.record("\(lesson.id) · \(lesson.title) · \(error)")
        }
    }
}
