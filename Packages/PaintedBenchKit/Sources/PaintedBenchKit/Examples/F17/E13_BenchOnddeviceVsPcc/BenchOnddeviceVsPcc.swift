#if EVALUATION_TESTS
import Evaluations
import Foundation
import FoundationModels
import Testing

struct BenchPair: SampleProtocol {
    let input: String
    let recordedLocal: Int
    let expected: Int?
}

struct GalleryAgreement: Evaluation {
    typealias Sample = BenchPair
    typealias Subject = ModelSubject<Int>
    let agreement = Metric("within five points")
    let live: Bool
    let dataset: ArrayLoader<Sample> = [
        .init(input: "A low ramp meets a band of reflected light.", recordedLocal: 83, expected: 88),
        .init(input: "A steep entrance beneath a single skylight.", recordedLocal: 74, expected: 84)
    ]

    func subject(from sample: Sample) async throws -> Subject {
        guard let reference = sample.expected else { throw CocoaError(.fileReadCorruptFile) }
        guard live else { return Subject(value: abs(sample.recordedLocal - reference)) }
        let cloud = PrivateCloudComputeLanguageModel()
        guard SystemLanguageModel.default.isAvailable, cloud.isAvailable,
              !cloud.quotaUsage.isLimitReached else { throw CocoaError(.featureUnsupported) }
        let prompt = "Assess visible access out of 100 from this maquette note. \(sample.input)"
        // region: languagemodelsession-1
        // focus: let local
        let local = try await LanguageModelSession(model: SystemLanguageModel.default)
            .respond(to: prompt, generating: CalibratedScore.self)
        let remote = try await LanguageModelSession(model: cloud)
            .respond(to: prompt, generating: CalibratedScore.self)
        // endregion: languagemodelsession-1
        return Subject(value: abs(local.content.mark - remote.content.mark))
    }
    var evaluators: Evaluators {
        Evaluator<Sample> { _, delta in
            // region: metric-2
            // focus: delta.value <= 5
            delta.value <= 5 ? agreement.passing() : agreement.failing()
            // endregion: metric-2
        }
    }
    func aggregateMetrics(using aggregator: inout MetricsAggregator) { aggregator.computeMean(of: agreement) }
}
@Test func galleryPairing() async throws {
    let live = ProcessInfo.processInfo.environment["MV_PCC_EVALS"] == "1"
    let audit = GalleryAgreement(live: live)
    let result = try await audit.run(info: ["source": live ? "live" : "fixture"])
    #expect(result.errors.inferenceFailureCount == 0)
    let rate = result.aggregateValue(.mean(of: audit.agreement))
    if !live { #expect(rate == 0.5) }
    print("Gallery agreement · \(rate)")
}
#else
import Foundation
import FoundationModels
import MultivitaminSupport

enum F17E13 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        "In Xcode, run PaintedBenchEvaluations.\nOne fixture pair agrees. Set MV_PCC_EVALS=1 only on an eligible host to compare fresh local and cloud scores."
    }
}
#endif
