#if EVALUATION_TESTS
import Evaluations
import Foundation
import FoundationModels
import Testing

@Generable struct SealDraft: Codable {
    var reference: String
    var deed: String
    var witness: String?
}

struct SealStructure: Evaluation {
    typealias Sample = ModelSample<SealDraft>
    typealias Subject = ModelSubject<SealDraft>
    let complete = Metric("required fields")
    let dataset: ArrayLoader<Sample> = [
        .init(prompt: "K-71|Path swept|Aiko", expected: nil),
        .init(prompt: "K-71|Path swept|", expected: nil),
        .init(prompt: "|Path swept|Aiko", expected: nil)
    ]

    func subject(from sample: Sample) async throws -> Subject {
        // region: modelsample-1
        // focus: omittingEmptySubsequences: false
        let fields = sample.input.promptDescription.split(separator: "|", omittingEmptySubsequences: false)
        // endregion: modelsample-1
        guard fields.count == 3 else { throw CocoaError(.fileReadCorruptFile) }
        return Subject(value: SealDraft(reference: String(fields[0]), deed: String(fields[1]),
                                        witness: fields[2].isEmpty ? nil : String(fields[2])))
    }
    var evaluators: Evaluators {
        Evaluator<Sample> { _, result in
            let draft = result.value
            // region: metric-2
            // focus: draft.witness?.isEmpty == false
            let valid = draft.reference == "K-71" && !draft.deed.isEmpty && draft.witness?.isEmpty == false
            return valid ? complete.passing() : complete.failing(rationale: "Return to the workshop.")
            // endregion: metric-2
        }
    }
    func aggregateMetrics(using aggregator: inout MetricsAggregator) { aggregator.computeMean(of: complete) }
}

@Test func requireADeedAndWitness() async throws {
    let audit = SealStructure()
    let result = try await audit.run()
    #expect(result.errors.inferenceFailureCount == 0)
    #expect(abs(result.aggregateValue(.mean(of: audit.complete)) - 1.0 / 3) < 0.001)
}
#else
import Foundation
import FoundationModels
import MultivitaminSupport

enum F17E07 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        "In Xcode, run DeedmarkEvaluations.\nExactly one draft has all three required fields."
    }
}
#endif
