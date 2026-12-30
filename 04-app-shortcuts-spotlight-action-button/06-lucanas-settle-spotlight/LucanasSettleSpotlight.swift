import AppIntents
import Foundation
import MultivitaminSupport

enum F04E06 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let pairs = try await PairQuery().allEntities()
        return "Saldar fichas con Chitbook\n\(pairs.count) open pair(s) in Lucanas"
    }
}
