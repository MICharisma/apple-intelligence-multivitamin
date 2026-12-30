#if EVALUATION_TESTS
import Evaluations
import Foundation
import FoundationModels
import Testing

struct CounterSigns: Evaluation {
    typealias Sample = ModelSample<String>
    typealias Subject = ModelSubject<String>

    let dataset: ArrayLoader<Sample> = [
        .init(prompt: "Thank you, early crew. Tips are optional."),
        .init(prompt: "Tips are optional."),
        .init(prompt: "Thank you. A tip buys a Christmas pack.")
    ]
    let warmth = Metric("thanks")
    let clarity = Metric("optional")

    func subject(from sample: Sample) async throws -> Subject {
        Subject(value: sample.input.promptDescription.lowercased())
    }

    var evaluators: Evaluators {
        Evaluator<Sample> { _, copy in
            copy.value.contains("thank") ? warmth.passing() : warmth.failing()
        }
        Evaluator<Sample> { _, copy in
            copy.value.contains("optional") ? clarity.passing() : clarity.failing()
        }
    }

    func aggregateMetrics(using aggregator: inout MetricsAggregator) {
        aggregator.computeMean(of: warmth)
        aggregator.computeMean(of: clarity)
    }
}

@Test(.evaluates(CounterSigns()))
func counterSignTerms() {
    let report = EvaluationContext.current.result
    #expect(abs(report.aggregateValue(.mean(of: CounterSigns().warmth)) - 2.0 / 3) < 0.001)
    #expect(abs(report.aggregateValue(.mean(of: CounterSigns().clarity)) - 2.0 / 3) < 0.001)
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
