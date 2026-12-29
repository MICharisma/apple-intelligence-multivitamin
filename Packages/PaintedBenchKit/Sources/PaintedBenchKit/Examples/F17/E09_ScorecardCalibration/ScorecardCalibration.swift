#if EVALUATION_TESTS
import Evaluations
import Foundation
import FoundationModels
import Testing

@Generable struct CalibratedScore { @Guide(.range(0...100)) var mark: Int }

struct CuratorCase: SampleProtocol {
    let input: String
    let expected: Int?
    let recorded: Int
}

struct Calibration: Evaluation {
    typealias Sample = CuratorCase
    typealias Subject = ModelSubject<Int>
    let error = Metric("distance from curator")
    let live: Bool
    let dataset: ArrayLoader<Sample> = [
        .init(input: "light", expected: 85, recorded: 75),
        .init(input: "moderate", expected: 85, recorded: 89),
        .init(input: "deep", expected: 85, recorded: 86)
    ]

    func subject(from sample: Sample) async throws -> Subject {
        guard live else { return Subject(value: sample.recorded) }
        let model = PrivateCloudComputeLanguageModel()
        guard model.isAvailable, !model.quotaUsage.isLimitReached else { throw CocoaError(.featureUnsupported) }
        // region: contextoptions-1
        // focus: ContextOptions.ReasoningLevel
        let level: ContextOptions.ReasoningLevel = switch sample.input {
        case "light": .light
        case "moderate": .moderate
        default: .deep
        }
        // endregion: contextoptions-1
        let result = try await LanguageModelSession(model: model).respond(
            to: "Rate this print out of 100. The burr fades near the right edge. Crosshatching holds the sky.",
            generating: CalibratedScore.self, contextOptions: .init(reasoningLevel: level))
        return Subject(value: result.content.mark)
    }

    var evaluators: Evaluators {
        Evaluator<Sample> { sample, score in
            guard let gold = sample.expected else { return error.ignore() }
            // region: metric-2
            // focus: abs(score.value - gold)
            return error.scoring(Double(abs(score.value - gold)), rationale: sample.input)
            // endregion: metric-2
        }
    }
    func aggregateMetrics(using aggregator: inout MetricsAggregator) { aggregator.computeMean(of: error) }
}

@Test func printCalibration() async throws {
    let live = ProcessInfo.processInfo.environment["MV_PCC_EVALS"] == "1"
    let audit = Calibration(live: live)
    let result = try await audit.run()
    #expect(result.errors.inferenceFailureCount == 0)
    let distance = result.aggregateValue(.mean(of: audit.error))
    if !live { #expect(distance == 5) }
    print("Mean absolute error · \(distance)")
}
#else
import Foundation
import FoundationModels
import MultivitaminSupport

enum F17E09 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        "In Xcode, run PaintedBenchEvaluations.\nThe three fixture errors are 10, 4 and 1. Live cloud requests require MV_PCC_EVALS=1 and an eligible host."
    }
}
#endif
