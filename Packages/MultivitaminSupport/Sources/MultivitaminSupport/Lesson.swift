import Foundation
import SwiftUI

public struct DeskError: LocalizedError, Equatable, Sendable {
    public let message: String
    public init(_ message: String) { self.message = message }
    public var errorDescription: String? { message }
}

public struct LessonInput: Sendable {
    public let text: String
    public let removeFromIndex: Bool
    public let images: [Data]
    public let confirm: @MainActor @Sendable (String) async -> Bool
    public let progress: @MainActor @Sendable (String) -> Void

    public init(_ text: String = "", images: [Data] = [], removeFromIndex: Bool = false,
                confirm: @escaping @MainActor @Sendable (String) async -> Bool = { _ in false },
                progress: @escaping @MainActor @Sendable (String) -> Void = { _ in }) {
        self.text = text
        self.removeFromIndex = removeFromIndex
        self.images = images
        self.confirm = confirm
        self.progress = progress
    }

    public func positiveAmount(limit: Int = 10_000) throws -> Int {
        guard let count = Int(text), (1...limit).contains(count) else {
            throw DeskError("Enter a whole number from 1 through \(limit).")
        }
        return count
    }
}

public struct Lesson: Identifiable, Sendable {
    public enum Mode: String, Sendable {
        case sample = "Run example"
        case preview = "Preview action"
        case index = "Add to Spotlight"
        case device = "Run on this device"
        case image = "Inspect photo"
        case cloudReview = "Inspect locally and review transfer"
        case pair = "Compare photos"
        case triptych = "Rank three posters"
        case lookup = "Search local Spotlight"
        case confirm = "Review sample change"
        case storeModel = "Check local StoreKit data"
        case cloud = "Send sample to Private Cloud Compute"
        case quota = "Check usage status"
        case skill = "Read skill"
        case test = "Show test steps"
        case recipe = "Show terminal recipe"
        case share = "Prepare handoff"

        public var photoCount: Int {
            switch self {
            case .image, .cloudReview: 1
            case .pair: 2
            case .triptych: 3
            default: 0
            }
        }
    }

    public let id: String
    public let feature: String
    public let title: String
    public let setting: String
    public let story: String
    public let idiom: String
    public let path: String
    public let mode: Mode
    public let inputTitle: String
    public let initial: String
    public let detail: (@MainActor @Sendable () -> AnyView)?
    public let run: @MainActor @Sendable (LessonInput) async throws -> String

    public init(_ id: String, feature: String, title: String, setting: String, story: String,
                idiom: String, path: String, mode: Mode, inputTitle: String = "", initial: String = "",
                detail: (@MainActor @Sendable () -> AnyView)? = nil,
                run: @escaping @MainActor @Sendable (LessonInput) async throws -> String) {
        self.id = id
        self.feature = feature
        self.title = title
        self.setting = setting
        self.story = story
        self.idiom = idiom
        self.path = path
        self.mode = mode
        self.inputTitle = inputTitle
        self.initial = initial
        self.detail = detail
        self.run = run
    }

    public var readerURL: URL {
        URL(string: "https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/\(path)")!
    }
}
