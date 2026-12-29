#if EVALUATION_TESTS
import Evaluations
import Foundation
import FoundationModels
import Testing

struct IOUJudge: Evaluation {
    typealias Sample = ModelSample<String>
    typealias Subject = ModelSubject<String>
    let fidelity = Metric("fidelity")
    let direction = Metric("creditor and count")
    let dataset: ArrayLoader<Sample> = [
        .init(prompt: "I owe Elena four shifts.", expected: "I owe Elena four shifts."),
        .init(prompt: "Elena owes me nine shifts.", expected: "I owe Elena four shifts.")
    ]

    func subject(from sample: Sample) async throws -> Subject {
        Subject(value: sample.input.promptDescription)
    }

    var evaluators: Evaluators {
        // region: scoringscale-1
        // focus: .passFail
        let scale = ScoringScale.passFail(
            passDescription: "The proposed rewrite keeps the named creditor and quantity in the reference.",
            failDescription: "The proposed rewrite changes who owes whom or the quantity in the reference."
        )
        // endregion: scoringscale-1
        let comparison = ModelJudgePrompt<Sample>(
            instructions: "Compare the candidate IOU with the original. Identical IOUs pass. Swapped debts fail.",
            evaluationTarget: { $0 },
            reference: { sample, _ in ["original": sample.expected ?? ""] }
        )
        // region: modeljudgeevaluator-2
        // focus: judge: SystemLanguageModel.default
        ModelJudgeEvaluator<Sample>("fidelity", scale: scale, judge: SystemLanguageModel.default, prompt: comparison)
        // endregion: modeljudgeevaluator-2
        // region: evaluator-3
        // focus: hasPrefix("I owe Elena four ")
        Evaluator<Sample> { _, draft in
            draft.value.hasPrefix("I owe Elena four ") ? direction.passing() : direction.failing()
        }
        // endregion: evaluator-3
    }
    func aggregateMetrics(using aggregator: inout MetricsAggregator) {
        aggregator.computeMean(of: fidelity)
        aggregator.computeMean(of: direction)
    }
}

@Test(.enabled(if: SystemLanguageModel.default.isAvailable))
func compareIOUJudgments() async throws {
    let test = IOUJudge()
    let report = try await test.run()
    #expect(report.errors.evaluatorFailureCount == 0)
    let mean = report.aggregateValue(.mean(of: test.fidelity))
    #expect((0...1).contains(mean))
    #expect(report.aggregateValue(.mean(of: test.direction)) == 0.5)
    print("IOU fidelity · \(mean) · inspect the reference pair before accepting a rewrite")
}
#else
import Foundation
import FoundationModels
import MultivitaminSupport

enum F17E06 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        "In Xcode, run ChitbookEvaluations.\nThe model’s judgment can vary. Compare its rate with the creditor check, which passes exactly one of two drafts."
    }
}
#endif
