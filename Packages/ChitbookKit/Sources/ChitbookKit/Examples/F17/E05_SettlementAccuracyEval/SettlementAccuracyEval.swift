#if EVALUATION_TESTS
import Evaluations
import Foundation
import FoundationModels
import Testing

// region: generable-1
// focus: struct Pair
@Generable struct Pair: Codable, Equatable {
    var credit: String
    var debt: String
    var sheets: Int
}
// endregion: generable-1

struct RackMatch: Evaluation {
    typealias Sample = ModelSample<Pair>
    typealias Subject = ModelSubject<Pair>
    let exact = Metric("exact pair")
    var dataset: ArrayLoader<Sample> {
        let gold = Pair(credit: "a", debt: "b", sheets: 24)
        return [
            .init(prompt: "a,b,24", expected: gold),
            .init(prompt: "b,a,24", expected: gold),
            .init(prompt: "a,b,12", expected: gold)
        ]
    }

    func subject(from sample: Sample) async throws -> Subject {
        let parts = sample.input.promptDescription.split(separator: ",")
        guard parts.count == 3, let quantity = Int(parts[2]) else { throw CocoaError(.fileReadCorruptFile) }
        return Subject(value: Pair(credit: String(parts[0]), debt: String(parts[1]), sheets: quantity))
    }

    var evaluators: Evaluators {
        Evaluator<Sample> { sample, candidate in
            // region: evaluator-2
            // focus: candidate.value == sample.expected
            candidate.value == sample.expected ? exact.passing() : exact.failing()
            // endregion: evaluator-2
        }
    }
    func aggregateMetrics(using aggregator: inout MetricsAggregator) { aggregator.computeMean(of: exact) }
}

@Test func debitCreditOrderMatters() async throws {
    let test = RackMatch()
    let report = try await test.run()
    #expect(report.errors.inferenceFailureCount == 0)
    #expect(abs(report.aggregateValue(.mean(of: test.exact)) - 1.0 / 3) < 0.001)
}
#else
import Foundation
import FoundationModels
import MultivitaminSupport

enum F17E05 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        "In Xcode, run ChitbookEvaluations.\nOne exact match out of three. Parse errors must fail the run."
    }
}
#endif
