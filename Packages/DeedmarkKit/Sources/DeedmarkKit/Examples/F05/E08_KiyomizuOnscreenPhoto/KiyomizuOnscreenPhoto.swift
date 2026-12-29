import AppIntents
import Foundation
import ImageIO
import MultivitaminSupport
import PhotosUI
import SwiftUI

struct PathPhoto: View {
    @State private var selection: PhotosPickerItem?
    @State private var photo: CGImage?
    @State private var note = ""
    let evidence = EvidenceEntity(source: .stones)

    var body: some View {
        VStack(alignment: .leading) {
            PhotosPicker("Choose a path photograph", selection: $selection, matching: .images)
            if let photo {
                Image(decorative: photo, scale: 1).resizable().scaledToFit().frame(maxHeight: 280)
                    // region: appentityidentifier-1
                    // focus: EntityIdentifier(for: evidence)
                    .appEntityIdentifier(EntityIdentifier(for: evidence))
                    // endregion: appentityidentifier-1
                    .accessibilityLabel(evidence.source.record)
            }
            Text(note).font(.caption)
        }
        .task(id: selection) {
            photo = nil
            note = ""
            guard let selection else { return }
            do {
                // region: loadtransferable-2
                // focus: loadTransferable(type: Data.self)
                guard let data = try await selection.loadTransferable(type: Data.self),
                      let image = CGImageSourceCreateWithData(data as CFData, nil),
                      let thumbnail = CGImageSourceCreateThumbnailAtIndex(image, 0, [
                        kCGImageSourceCreateThumbnailFromImageAlways: true,
                // endregion: loadtransferable-2
                        kCGImageSourceCreateThumbnailWithTransform: true,
                        kCGImageSourceThumbnailMaxPixelSize: 1024
                      ] as CFDictionary) else { throw DeskError("Choose another photograph.") }
                try Task.checkCancellation()
                photo = thumbnail
                note = evidence.source.record
            } catch {
                if !Task.isCancelled { note = error.localizedDescription }
            }
        }
    }
}

@MainActor func photoReview() -> AnyView { AnyView(PathPhoto()) }

enum F05E08 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let match = try await EvidenceDrawer().entities(for: [Evidence.stones.id])
        return match.first?.source.record ?? "Checklist unavailable."
    }
}
