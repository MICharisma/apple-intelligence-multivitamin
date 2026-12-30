import AppIntents
import Foundation
import MultivitaminSupport

struct ReceiptEntity: AppEntity {
    static let typeDisplayRepresentation = TypeDisplayRepresentation(name: "Current local entitlement")
    static let defaultQuery = ReceiptQuery()
    @Property(title: "Product ID") var productID: String
    var id: String { productID }
    var displayRepresentation: DisplayRepresentation { .init(title: "\(productID)") }
    init(product: String) { productID = product }
}

struct ReceiptQuery: EntityPropertyQuery {
    typealias ComparatorMappingType = String
    static var properties: QueryProperties {
        QueryProperties {
            Property(\ReceiptEntity.$productID) { EqualToComparator { $0 } }
        }
    }
    static var sortingOptions: SortingOptions { SortingOptions { SortableBy(\ReceiptEntity.$productID) } }

    @MainActor func suggestedEntities() async throws -> [ReceiptEntity] {
        VenueDesk.shared.entitlements.sorted().map(ReceiptEntity.init)
    }

    func entities(for identifiers: [String]) async throws -> [ReceiptEntity] {
        try await suggestedEntities().filter { identifiers.contains($0.id) }
    }

    func entities(matching ids: [String], mode: ComparatorMode, sortedBy: [EntityQuerySort<ReceiptEntity>],
                  limit: Int?) async throws -> [ReceiptEntity] {
        let receipts = try await suggestedEntities().filter { item in
            ids.isEmpty || (mode == .and ? ids.allSatisfy { $0 == item.id } : ids.contains(item.id))
        }
        let ordered = sortedBy.first?.order == .descending ? Array(receipts.reversed()) : receipts
        return Array(ordered.prefix(limit ?? ordered.count))
    }
}

enum F03E11 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let live = try await ReceiptQuery().entities(matching: [input.text], mode: .and, sortedBy: [], limit: 1)
        return live.first?.id ?? "No current entitlement. Refresh the wallet at the counter. A tip is consumable."
    }
}
