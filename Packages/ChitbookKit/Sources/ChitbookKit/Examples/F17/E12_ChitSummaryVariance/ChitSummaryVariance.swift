#if EVALUATION_TESTS
import Evaluations
import Foundation
import FoundationModels
import Testing

struct BathSummaries: Evaluation {
    typealias Sample = ModelSample<String>
    typealias Subject = ModelSubject<String>
    let words = Metric("word count")
    // region: arrayloader-1
    // focus: ArrayLoader(samples:
    let dataset: ArrayLoader<Sample> = ArrayLoader(samples: [
        "Two baths", "Two baths remain", "Two baths left today", "Two baths"
    ].map { Sample(prompt: $0) })

    // endregion: arrayloader-1
    func subject(from sample: Sample) async throws -> Subject { Subject(value: sample.input.promptDescription) }

    var evaluators: Evaluators {
        Evaluator<Sample> { _, draft in
            words.scoring(Double(draft.value.split(whereSeparator: \.isWhitespace).count))
        }
    }
    func aggregateMetrics(using aggregator: inout MetricsAggregator) {
        // region: metricsaggregator-2
        // focus: computeVariance
        aggregator.computeMean(of: words)
        aggregator.computeVariance(of: words)
        // endregion: metricsaggregator-2
    }
}

@Test func repeatLengthSpread() async throws {
    let audit = BathSummaries()
    let report = try await audit.run()
    #expect(report.aggregateValue(.mean(of: audit.words)) == 2.75)
    #expect(report.aggregateValue(.variance(of: audit.words)) > 0)
}
#else
import Foundation
import FoundationModels
import MultivitaminSupport

enum F17E12 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        "In Xcode, run ChitbookEvaluations.\nThe mean is 2.75 words. The variance is positive."
    }
}
#endif
