import AppIntents
import Foundation
import MultivitaminSupport

@available(iOS 27.3, macOS 27.3, *)
struct LessonAccess: TransientAppEntity {
    static let typeDisplayRepresentation = TypeDisplayRepresentation(name: "Workshop access")
    @Property(title: "Available") var unlocked: Bool
    // region: visibility-1
    // focus: visibility: .internal
    @Property(title: "Local product ID", visibility: .internal) var lookup: String
    // endregion: visibility-1
    var displayRepresentation: DisplayRepresentation { unlocked ? "Available" : "Locked" }
}

@available(iOS 27.3, macOS 27.3, *)
@AppIntent(.tool)
struct CheckKotoAccess: AppIntent {
    static let title: LocalizedStringResource = "Check advanced koto access"
    static let description = IntentDescription("Check access to advanced fingering without buying or restoring.")

    @MainActor func perform() async throws -> some IntentResult & ReturnsValue<LessonAccess> {
        await VenueDesk.shared.refresh()
        let answer = LessonAccess()
        answer.lookup = Offering.koto.id
        // region: transientappentity-2
        // focus: entitlements.contains(answer.lookup)
        answer.unlocked = VenueDesk.shared.entitlements.contains(answer.lookup)
        // endregion: transientappentity-2
        return .result(value: answer)
    }
}

enum F07E02 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        guard #available(iOS 27.3, macOS 27.3, *) else {
            throw DeskError("This Siri AI lesson requires iOS or macOS 27.3 or later.")
        }
        let result = try await CheckKotoAccess().perform()
        return result.value?.unlocked == true ? "Advanced fingering available." : "No current local entitlement."
    }
}
