import SwiftUI

struct TrendsScreen: View {
    @Environment(TrajectoryStore.self) private var store

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    Text("30-day rolling picture, updated daily. Tap any metric to explore.")
                        .font(.subheadline)
                        .foregroundStyle(Palette.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                        .padding(.bottom, 20)

                    VStack(spacing: 10) {
                        ForEach(store.metrics) { metric in
                            if metric.hasData {
                                NavigationLink(value: metric) {
                                    TrendCard(metric: metric, showNote: true, showsChevron: true)
                                }
                                .buttonStyle(.plain)
                            } else {
                                TrendCard(metric: metric, showNote: true)
                            }
                        }
                    }

                    Text("Trends are only shown when there's enough data to be meaningful.\nHolding steady is good news.")
                        .font(.footnote)
                        .foregroundStyle(Palette.textTertiary)
                        .multilineTextAlignment(.center)
                        .frame(maxWidth: .infinity)
                        .padding(.horizontal, 16)
                        .padding(.top, 28)
                }
                .padding(.horizontal, 20)
                .padding(.top, 4)
                .padding(.bottom, 32)
            }
            .background(Palette.background)
            .navigationTitle("Trends")
            .navigationDestination(for: Metric.self) { metric in
                MetricDetailScreen(metric: metric)
            }
        }
    }
}
