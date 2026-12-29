import Foundation
import FoundationModels
import MultivitaminSupport

@Generable struct PatchNote {
    var funding: String
    var destination: String
    var wording: String
}

/// The sample intercepts every request in this ephemeral session before DNS.
private final class RecordedPartner: URLProtocol, @unchecked Sendable {
    override class func canInit(with request: URLRequest) -> Bool { true }
    override class func canonicalRequest(for request: URLRequest) -> URLRequest { request }
    override func stopLoading() {}
    override func startLoading() {
        guard let url = request.url, url.host == "copy.invalid", request.httpMethod == "POST",
              let response = HTTPURLResponse(url: url, statusCode: 200, httpVersion: nil, headerFields: nil)
        else { client?.urlProtocol(self, didFailWithError: URLError(.badURL)); return }
        let note = PatchNote(funding: "ethereum", destination: "base", wording: "Please review the patch before releasing the hold.")
        client?.urlProtocol(self, didReceive: response, cacheStoragePolicy: .notAllowed)
        client?.urlProtocol(self, didLoad: Data(note.generatedContent.jsonString.utf8))
        client?.urlProtocolDidFinishLoading(self)
    }
}

struct ToneAdapter: LanguageModel {
    var capabilities: LanguageModelCapabilities { .init([.guidedGeneration]) }
    let executorConfiguration = URL(string: "https://copy.invalid/patch-note")!

    struct Executor: LanguageModelExecutor {
        let url: URL
        init(configuration: URL) { url = configuration }
        nonisolated(nonsending) func respond(
            to request: LanguageModelExecutorGenerationRequest,
            model: ToneAdapter,
            streamingInto channel: LanguageModelExecutorGenerationChannel
        ) async throws {
            guard case .prompt(let prompt) = request.transcript.last,
                  case .text(let text) = prompt.segments.first else { throw DeskError("Expected a text brief.") }
            var post = URLRequest(url: url)
            post.httpMethod = "POST"
            post.setValue("application/json", forHTTPHeaderField: "Content-Type")
            post.httpBody = try JSONEncoder().encode(["brief": text.content])
            // region: urlprotocol-1
            // focus: configuration.protocolClasses
            let configuration = URLSessionConfiguration.ephemeral
            configuration.protocolClasses = [RecordedPartner.self]
            let session = URLSession(configuration: configuration)
            defer { session.invalidateAndCancel() }
            // endregion: urlprotocol-1
            // region: urlsession-2
            // focus: session.data(for: post)
            let (data, response) = try await session.data(for: post)
            guard (response as? HTTPURLResponse)?.statusCode == 200,
                  let json = String(data: data, encoding: .utf8) else { throw URLError(.badServerResponse) }
            await channel.send(.response(action: .appendText(json, tokenCount: 0)))
            // endregion: urlsession-2
        }
    }
}

enum F16E13 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let session = LanguageModelSession(model: ToneAdapter())
        let note = try await session.respond(to: "Write a calm review note for the simulated Ethereum to Base patch.",
                                             generating: PatchNote.self).content
        let plan = Bounty.patch
        // region: generable-3
        // focus: ChainID(rawValue: note.funding)
        guard ChainID(rawValue: note.funding) == plan.funding.chain,
              ChainID(rawValue: note.destination) == plan.legs.first?.chain else {
            throw DeskError("The partner changed the route.")
        }
        // endregion: generable-3
        return "Recorded partner · \(note.wording)"
    }
}
