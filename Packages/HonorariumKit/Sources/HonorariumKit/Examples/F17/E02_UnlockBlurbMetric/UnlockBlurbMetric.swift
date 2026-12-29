#if EVALUATION_TESTS
import Evaluations
import Foundation
import FoundationModels
import Testing

private func unpriced(_ text: String) -> Bool {
    !text.contains { $0.isNumber || $0.isCurrencySymbol }
        && !["free", "euros", "dollars"].contains(where: text.lowercased().contains)
}

struct BlurbAudit: Evaluation {
    typealias Sample = ModelSample<Bool>
    typealias Subject = ModelSubject<Bool>
    let metric = Metric("price classification")
    let dataset: ArrayLoader<Sample> = [
        .init(prompt: "Try the crossing study.", expected: true),
        .init(prompt: "Unlock for €9.", expected: false),
        .init(prompt: "The pack is free today.", expected: false)
    ]

    // region: modelsubject-1
    // focus: unpriced(sample.input.promptDescription)
    func subject(from sample: Sample) async throws -> Subject {
        Subject(value: unpriced(sample.input.promptDescription))
    }
    // endregion: modelsubject-1

    var evaluators: Evaluators {
        // region: metric-2
        // focus: sample.expected == answer.value
        Evaluator<Sample> { sample, answer in
            sample.expected == answer.value ? metric.passing() : metric.failing(rationale: "Inspect price wording.")
        }
        // endregion: metric-2
    }
    func aggregateMetrics(using aggregator: inout MetricsAggregator) { aggregator.computeMinimum(of: metric) }
}

@Test func shelfPriceGuard() async throws {
    let audit = BlurbAudit()
    let result = try await audit.run()
    #expect(result.errors.inferenceFailureCount == 0)
    #expect(result.aggregateValue(.minimum(of: audit.metric)) == 1)
}
#else
import Foundation
import FoundationModels
import MultivitaminSupport

enum F17E02 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        "In Xcode, run HonorariumEvaluations.\nThe lesson card is accepted. The euro price and the free offer are both rejected."
    }
}
#endif
