import Evaluations
import Foundation
import Testing

/// The three input rows come from the F18E13 recipe, or this tiny offline fixture.
struct PosterRow: SampleProtocol {
    let input: String
    let expected: String?
}

struct PosterBatch: Evaluation {
    typealias Sample = PosterRow
    typealias Subject = ModelSubject<String>
    let url: URL
    let populated = Metric("nonempty note")
    var dataset: JSONLoader<Sample> { JSONLoader(url: url) }

    func subject(from sample: Sample) async throws -> Subject { Subject(value: sample.input) }

    var evaluators: Evaluators {
        Evaluator<Sample> { _, subject in
            subject.value.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
                ? populated.failing() : populated.passing()
        }
    }

    func aggregateMetrics(using aggregator: inout MetricsAggregator) {
        aggregator.computeMinimum(of: populated)
    }
}

@Test func loadPosterBatch() async throws {
    let path = ProcessInfo.processInfo.environment["MV_POSTER_BATCH"]
    print(path == nil ? "Using the three local fixture rows" : "Reading the fm poster batch")
    let temporary = URL.temporaryDirectory.appending(path: "\(UUID()).json")
    defer { if path == nil { try? FileManager.default.removeItem(at: temporary) } }
    if path == nil {
        let rows = zip(["Dark edges", "Reverse curl", "Light border"], ["left", "center", "right"])
            .map { PosterRow(input: $0, expected: $1) }
        try JSONEncoder().encode(rows).write(to: temporary)
    }
    let batch = PosterBatch(url: path.map { URL(filePath: $0) } ?? temporary)
    var labels: [String] = []
    for try await row in batch.dataset.stream { labels.append(try #require(row.expected)) }
    #expect(labels == ["left", "center", "right"])
    let report = try await batch.run()
    #expect(report.errors.inferenceFailureCount == 0)
    #expect(report.aggregateValue(.minimum(of: batch.populated)) == 1)
}
