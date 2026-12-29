#if EVALUATION_TESTS
import Evaluations
import Foundation
import FoundationModels
import Testing

struct PanelCritique: Evaluation {
    typealias Sample = ModelSample<String>
    typealias Subject = ModelSubject<String>
    let biography = Metric("invented biography")
    let observation = Metric("visual evidence")
    let dataset: ArrayLoader<Sample> = [
        .init(prompt: "The empty stair delays the turn."),
        .init(prompt: "The artist grew up here. The door frames the stair."),
        .init(prompt: "The artist was born in Seoul.")
    ]
    func subject(from sample: Sample) async throws -> Subject { Subject(value: sample.input.promptDescription) }
    var evaluators: Evaluators {
        // region: evaluator-1
        // focus: grew up
        Evaluator<Sample> { _, draft in
            let invented = ["grew up", "was born"].contains(where: draft.value.contains)
            return invented ? biography.failing() : biography.passing()
        }
        // endregion: evaluator-1
        // region: evaluator-2
        // focus: draft.value.contains("stair")
        Evaluator<Sample> { _, draft in
            draft.value.contains("stair") ? observation.passing() : observation.failing()
        }
        // endregion: evaluator-2
    }
    func aggregateMetrics(using aggregator: inout MetricsAggregator) {
        aggregator.computeMean(of: biography)
        aggregator.computeMean(of: observation)
    }
}
@Test func critiqueThePanel() async throws {
    let audit = PanelCritique()
    let report = try await audit.run()
    #expect(abs(report.aggregateValue(.mean(of: audit.biography)) - 1.0 / 3) < 0.001)
    #expect(abs(report.aggregateValue(.mean(of: audit.observation)) - 2.0 / 3) < 0.001)
}
#else
import Foundation
import FoundationModels
import MultivitaminSupport

enum F17E10 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        "In Xcode, run PaintedBenchEvaluations.\nOne critique avoids the known claims. Two mention a visible stair. This small fixture is not a general fact checker."
    }
}
#endif
