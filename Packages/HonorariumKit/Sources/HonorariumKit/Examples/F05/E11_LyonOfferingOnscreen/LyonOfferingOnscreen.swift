import AppIntents
import Foundation
import MultivitaminSupport
import SwiftUI

struct FamilySeatDetail: View {
    let tier = OfferingEntity(.family)
    var body: some View {
        // region: appentity-1
        // focus: tier.title
        GroupBox(tier.title) {
            Label(tier.venue, systemImage: "theatermasks")
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        // endregion: appentity-1
        // region: appentityidentifier-2
        // focus: EntityIdentifier(for: tier)
        .appEntityIdentifier(EntityIdentifier(for: tier))
        // endregion: appentityidentifier-2
    }
}

@MainActor func seatReview() -> AnyView { AnyView(FamilySeatDetail()) }

enum F05E11 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let tier = OfferingEntity(.family)
        let listings = try await OfferingQuery().entities(for: [tier.id])
        return listings.first.map { "\($0.venue) · \($0.id)" } ?? "Seat not listed."
    }
}
