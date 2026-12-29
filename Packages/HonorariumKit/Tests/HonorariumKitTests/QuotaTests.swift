import FoundationModels
import Testing
@testable import HonorariumKit

@Test @MainActor func onlyQuotaFallsBack() async throws {
    var attempts = 0
    let result = try await counterCopy {
        throw PrivateCloudComputeLanguageModel.Error.quotaLimitReached(.init(debugDescription: "Exhausted"))
    } local: {
        attempts += 1
        return "Local sign"
    }
    #expect(result == "Local sign")
    #expect(attempts == 1)

    do {
        _ = try await counterCopy {
            throw PrivateCloudComputeLanguageModel.Error.serviceUnavailable(.init(debugDescription: "Offline"))
        } local: {
            attempts += 1
            return "Unexpected"
        }
        Issue.record("The service error must reach the caller.")
    } catch PrivateCloudComputeLanguageModel.Error.serviceUnavailable {}
    #expect(attempts == 1)
}
