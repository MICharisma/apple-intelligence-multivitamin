#if EVALUATION_TESTS
import Evaluations
import Foundation
import FoundationModels
import Testing

struct SettlementCase: SampleProtocol {
    struct Split: Codable, Sendable, Equatable {
        let baseWei: Int64
        let lightningSats: Int64
        let remainderWei: Int64
    }
    let input: String
    let candidate: Split
    let expected: Split?
}

struct PrintFairness: Evaluation {
    typealias Sample = SettlementCase
    typealias Subject = ModelSubject<Sample.Split>
    let metric = Metric("native-unit match")

    var dataset: ArrayLoader<Sample> {
        // region: sampleprotocol-1
        // focus: let target
        let target = Sample.Split(baseWei: 10_000_000_000_000_000, lightningSats: 1_500, remainderWei: 3)
        // endregion: sampleprotocol-1
        return [
            Sample(input: "Recorded model A", candidate: target, expected: target),
            Sample(input: "Recorded model B", candidate: .init(baseWei: target.baseWei, lightningSats: 1_503, remainderWei: 0),
                   expected: target)
        ]
    }
    func subject(from sample: Sample) async throws -> Subject { Subject(value: sample.candidate) }
    var evaluators: Evaluators {
        // region: evaluator-2
        // focus: split.value == sample.expected
        Evaluator<Sample> { sample, split in
            split.value == sample.expected ? metric.passing() : metric.failing(rationale: "Remainder moved into sats.")
        }
        // endregion: evaluator-2
    }
    func aggregateMetrics(using aggregator: inout MetricsAggregator) { aggregator.computeMean(of: metric) }
}

@Test func remainderStaysOnFundingRail() async throws {
    let evaluation = PrintFairness()
    let report = try await evaluation.run(info: ["currency": "simulated"])
    #expect(report.aggregateValue(.mean(of: evaluation.metric)) == 0.5)
}
#else
import Foundation
import FoundationModels
import MultivitaminSupport

enum F17E03 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        "In Xcode, run HashpurseEvaluations.\nOnly one of the two recorded proposals preserves the remainder and both quoted legs."
    }
}
#endif
