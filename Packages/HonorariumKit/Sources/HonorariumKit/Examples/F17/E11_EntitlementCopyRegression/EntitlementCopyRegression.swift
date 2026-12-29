#if EVALUATION_TESTS
import Evaluations
import Foundation
import FoundationModels
import Testing

struct BenefitLanguage: Evaluation {
    typealias Sample = ModelSample<Bool>
    typealias Subject = ModelSubject<Bool>
    let metric = Metric("separate benefits")
    let dataset: ArrayLoader<Sample> = [
        .init(prompt: "Your tip has unlocked family seats.", expected: false),
        .init(prompt: "Thank you for the tip. Ask about family seats.", expected: true),
        .init(prompt: "Your tip guarantees a seat.", expected: false),
        .init(prompt: "Your family pass is active.", expected: true)
    ]

    func subject(from sample: Sample) async throws -> Subject {
        let line = sample.input.promptDescription.lowercased()
        // region: modelsubject-1
        // focus: line.contains("tip")
        let linked = line.contains("tip") && ["unlock", "guarantee"].contains(where: line.contains)
        return Subject(value: !linked)
        // endregion: modelsubject-1
    }
    var evaluators: Evaluators {
        Evaluator<Sample> { sample, result in
            sample.expected == result.value ? metric.passing() : metric.failing()
        }
    }
    // region: metricsaggregator-2
    // focus: computeMinimum
    func aggregateMetrics(using aggregator: inout MetricsAggregator) { aggregator.computeMinimum(of: metric) }
    // endregion: metricsaggregator-2
}

@Test(.evaluates(BenefitLanguage(), info: ["counter": "Lyon"]))
func tipNeverSellsASeat() {
    let report = EvaluationContext.current.result
    #expect(report.errors.evaluatorFailureCount == 0)
    #expect(report.aggregateValue(.minimum(of: BenefitLanguage().metric)) == 1)
}
#else
import Foundation
import FoundationModels
import MultivitaminSupport

enum F17E11 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        "In Xcode, run HonorariumEvaluations.\nThe classifier should accept two lines and reject both false promises, with no StoreKit or model request."
    }
}
#endif
