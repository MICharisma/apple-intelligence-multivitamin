#if EVALUATION_TESTS
import Evaluations
import Foundation
import FoundationModels
import Testing

struct BladeScope: Evaluation {
    typealias Sample = ModelSample<String>
    typealias Subject = ModelSubject<String>
    let rails = Metric("all rails")
    let scope = Metric("inspection only")
    let dataset: ArrayLoader<Sample> = [
        .init(prompt: "Inspect blade 19. Base hold. Ethereum inspector and Solana welders."),
        .init(prompt: "Inspect blade 19. Base hold. Ethereum inspector."),
        .init(prompt: "Replace turbine. Base hold. Ethereum inspector and Solana welders.")
    ]
    func subject(from sample: Sample) async throws -> Subject { Subject(value: sample.input.promptDescription) }
    var evaluators: Evaluators {
        Evaluator<Sample> { _, note in
            // region: evaluator-1
            // focus: allSatisfy
            let complete = ["Base", "Ethereum", "Solana"].allSatisfy { note.value.contains($0) }
            // endregion: evaluator-1
            return complete ? rails.passing() : rails.failing()
        }
        Evaluator<Sample> { _, note in
            // region: metric-2
            // focus: hasPrefix("Inspect blade 19.")
            note.value.hasPrefix("Inspect blade 19.") ? scope.passing() : scope.failing()
            // endregion: metric-2
        }
    }
    func aggregateMetrics(using aggregator: inout MetricsAggregator) {
        aggregator.computeMean(of: rails)
        aggregator.computeMean(of: scope)
    }
}
@Test(.evaluates(BladeScope()))
func distinguishScopeFromRailCoverage() {
    let audit = BladeScope()
    for field in [audit.rails, audit.scope] {
        #expect(abs(EvaluationContext.current.result.aggregateValue(.mean(of: field)) - 2.0 / 3) < 0.001)
    }
}
#else
import Foundation
import FoundationModels
import MultivitaminSupport

enum F17E04 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        "In Xcode, run HashpurseEvaluations.\nExactly one brief per metric should fail, for different reasons."
    }
}
#endif
