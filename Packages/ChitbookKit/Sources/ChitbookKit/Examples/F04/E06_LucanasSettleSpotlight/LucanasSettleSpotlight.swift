import AppIntents
import Foundation
import MultivitaminSupport

enum F04E06 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        // region: appshortcutphrase-1
        // focus: PairQuery().allEntities()
        let pairs = try await PairQuery().allEntities()
        // endregion: appshortcutphrase-1
        // region: appshortcut-2
        // focus: pairs.count
        return "Saldar fichas con Chitbook\n\(pairs.count) open pair(s) in Lucanas"
        // endregion: appshortcut-2
    }
}
