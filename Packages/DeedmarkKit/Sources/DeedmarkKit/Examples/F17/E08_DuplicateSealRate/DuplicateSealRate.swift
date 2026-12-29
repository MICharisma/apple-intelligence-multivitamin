#if EVALUATION_TESTS
import Evaluations
import Foundation
import FoundationModels
import Testing

struct FilingPaths: Evaluation {
    typealias Sample = ModelSample<Int>
    typealias Subject = ModelSubject<Int>
    let duplicate = Metric("extra issues")
    let dataset: ArrayLoader<Sample> = [
        .init(prompt: "search,issue,lookup,reuse", expected: 0),
        .init(prompt: "search,issue,issue", expected: 1),
        .init(prompt: "lookup,reuse", expected: 0)
    ]

    func subject(from sample: Sample) async throws -> Subject {
        // region: modelsubject-1
        // focus: count(where:
        let count = sample.input.promptDescription.split(separator: ",").count(where: { $0 == "issue" })
        // endregion: modelsubject-1
        return Subject(value: max(0, count - 1))
    }
    var evaluators: Evaluators {
        Evaluator<Sample> { sample, result in
            guard result.value == sample.expected else { throw CocoaError(.fileReadCorruptFile) }
            return duplicate.scoring(Double(result.value))
        }
    }
    func aggregateMetrics(using aggregator: inout MetricsAggregator) {
        // region: metricsaggregator-2
        // focus: computeMaximum
        aggregator.computeMaximum(of: duplicate)
        aggregator.computeMean(of: duplicate)
        // endregion: metricsaggregator-2
    }
}
@Test(.evaluates(FilingPaths()))
func retriesDoNotHideDuplicates() {
    let result = EvaluationContext.current.result
    let metric = FilingPaths().duplicate
    #expect(result.errors.evaluatorFailureCount == 0)
    #expect(result.aggregateValue(.maximum(of: metric)) == 1)
    #expect(abs(result.aggregateValue(.mean(of: metric)) - 1.0 / 3) < 0.001)
}
#else
import Foundation
import FoundationModels
import MultivitaminSupport

enum F17E08 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        "In Xcode, run DeedmarkEvaluations.\nOne of three paths creates one duplicate."
    }
}
#endif
