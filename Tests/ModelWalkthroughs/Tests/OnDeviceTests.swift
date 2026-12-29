import AppKit
import FoundationModels
import MultivitaminSupport
import SwiftUI
import Testing
@testable import ChitbookKit
@testable import DeedmarkKit
@testable import HashpurseKit
@testable import HonorariumKit
@testable import PaintedBenchKit

@MainActor private var examples: [Lesson] {
    HonorariumKit.lessons + ChitbookKit.lessons + HashpurseKit.lessons + DeedmarkKit.lessons + PaintedBenchKit.lessons
}

/// Only the example defaults and drawings made here enter the session.
/// Never reads Photos, Spotlight or StoreKit. No cloud requests.
@MainActor @Test(.enabled(if: ProcessInfo.processInfo.environment["MV_DEVICE_LESSONS"] != nil))
func runLocalModelLessons() async throws {
    let group = try #require(ProcessInfo.processInfo.environment["MV_DEVICE_LESSONS"])
    let selected = examples.filter {
        ($0.mode == .device || [.image, .pair, .triptych].contains($0.mode) || $0.mode == .confirm)
            && (group == "all" || $0.id.hasPrefix(group))
    }.sorted { $0.id < $1.id }
    try #require(!selected.isEmpty, "Choose a device chapter such as F10 or an example such as F13E10.")
    for lesson in selected {
        do {
            let photos = try (0..<lesson.mode.photoCount).map { try sampleImage(lesson.id, index: $0) }
            let result = try await lesson.run(LessonInput(lesson.initial, images: photos))
            #expect(!result.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty, "Empty result for \(lesson.id)")
            print("\(lesson.id) · \(result.prefix(280))")
        } catch {
            Issue.record("\(lesson.id) · \(lesson.title) · \(error)")
        }
    }
}

@MainActor private func sampleImage(_ id: String, index: Int) throws -> Data {
    let title = switch id {
    case "F12E07", "F13E07", "F15E07", "F18E07": "PATH K-71 · SWEPT"
    case "F12E09", "F13E09": "ALB-441"
    case "F13E01": "GREDA  ·  MOLDS"
    case "F13E02": "1 EXTRA FIDDLE HOUR"
    case "F13E03": "BLADE 19"
    case "F13E04": "PANEL SEVEN"
    case "F13E05": "FABRIANO"
    case "F13E06": "SECOND CARD  II"
    case "F13E08": index == 0 ? "WRIST JOINT" : "ÉMILE · CORD REPLACED"
    case "F13E10": "PALERMO  \(index + 1)"
    case "F13E11": "LATE SET · DISTRICT SIX"
    case "F13E12": "FIRST DRAW +4"
    default: "HARBOUR GALLERY"
    }
    let poster = VStack(spacing: 34) {
        Text(title).font(.system(size: 36, weight: .bold, design: .rounded))
        ForEach(0..<(index + 2), id: \.self) { _ in
            RoundedRectangle(cornerRadius: 10).fill(index == 1 ? Color.orange : Color.teal)
                .frame(width: 230, height: 52)
        }
    }.frame(width: 620, height: 520).foregroundStyle(.black).background(.white)
    let image = try #require(ImageRenderer(content: poster).cgImage)
    return try #require(NSBitmapImageRep(cgImage: image).representation(using: .png, properties: [:]))
}
