import AppIntents
import Foundation
import MultivitaminSupport
import SwiftUI

struct FamilySeatDetail: View {
    let tier = OfferingEntity(.family)
    var body: some View {
        GroupBox(tier.title) {
            Label(tier.venue, systemImage: "theatermasks")
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .appEntityIdentifier(EntityIdentifier(for: tier))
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
