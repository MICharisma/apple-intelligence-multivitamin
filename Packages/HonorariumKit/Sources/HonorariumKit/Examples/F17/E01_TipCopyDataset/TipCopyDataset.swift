#if EVALUATION_TESTS
import Evaluations
import Foundation
import FoundationModels
import Testing

struct CounterSigns: Evaluation {
    typealias Sample = ModelSample<String>
    typealias Subject = ModelSubject<String>

    // region: arrayloader-1
    // focus: ArrayLoader<Sample>
    let dataset: ArrayLoader<Sample> = [
        .init(prompt: "Thank you, early crew. Tips are optional."),
        .init(prompt: "Tips are optional."),
        .init(prompt: "Thank you. A tip buys a Christmas pack.")
    ]
    // endregion: arrayloader-1
    let warmth = Metric("thanks")
    let clarity = Metric("optional")

    func subject(from sample: Sample) async throws -> Subject {
        Subject(value: sample.input.promptDescription.lowercased())
    }

    var evaluators: Evaluators {
        // region: evaluator-2
        // focus: Evaluator<Sample>
        Evaluator<Sample> { _, copy in
            copy.value.contains("thank") ? warmth.passing() : warmth.failing()
        }
        Evaluator<Sample> { _, copy in
            copy.value.contains("optional") ? clarity.passing() : clarity.failing()
        }
        // endregion: evaluator-2
    }

    func aggregateMetrics(using aggregator: inout MetricsAggregator) {
        aggregator.computeMean(of: warmth)
        aggregator.computeMean(of: clarity)
    }
}

// region: evaluates-3
// focus: .evaluates(CounterSigns())
@Test(.evaluates(CounterSigns()))
func counterSignTerms() {
    let report = EvaluationContext.current.result
    #expect(abs(report.aggregateValue(.mean(of: CounterSigns().warmth)) - 2.0 / 3) < 0.001)
    #expect(abs(report.aggregateValue(.mean(of: CounterSigns().clarity)) - 2.0 / 3) < 0.001)
// endregion: evaluates-3
}
#else
import Foundation
import FoundationModels
import MultivitaminSupport

enum F17E01 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        "In Xcode, run HonorariumEvaluations.\nTwo of three signs thank the crew. Two of three explain that tips are optional."
    }
}
#endif
