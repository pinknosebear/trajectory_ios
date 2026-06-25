import SwiftUI

// MARK: - Provider abstraction
//
// Screens never talk to a data source directly — they read from `TrajectoryStore`,
// which is fed by a `MetricProvider`. Today that's `MockMetricProvider` (the Figma
// sample data). In a later phase, a `HealthKitMetricProvider` can compute the same
// `Metric` shape from real Apple Health samples (30-day rolling averages, Time in
// Range, etc.) and be dropped in without touching a single view.

protocol MetricProvider: Sendable {
    nonisolated func loadMetrics() async -> [Metric]
}

struct MockMetricProvider: MetricProvider {
    nonisolated init() {}
    nonisolated func loadMetrics() async -> [Metric] { SampleData.metrics }
}

// MARK: - Store

@MainActor
@Observable
final class TrajectoryStore {
    private let provider: MetricProvider
    private(set) var metrics: [Metric] = []

    init(provider: MetricProvider = MockMetricProvider()) {
        self.provider = provider
    }

    func load() async {
        metrics = await provider.loadMetrics()
    }

    func metric(id: String) -> Metric? {
        metrics.first { $0.id == id }
    }
}
