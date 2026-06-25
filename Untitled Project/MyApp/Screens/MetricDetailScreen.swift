import SwiftUI
import Charts

struct MetricDetailScreen: View {
    let metric: Metric

    private var lineColor: Color {
        metric.direction.chartColor(isGoodNews: metric.isGoodNews)
    }

    private var indexed: [(index: Int, value: Double)] {
        Array(metric.sparklineValues.enumerated()).map { ($0.offset, $0.element) }
    }

    private var yDomain: ClosedRange<Double> {
        let lo = (metric.sparklineValues.min() ?? 0) - metric.bandNoise * 2.2
        let hi = (metric.sparklineValues.max() ?? 1) + metric.bandNoise * 2.2
        return lo...max(hi, lo + 1)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                Text(metric.label)
                    .font(.system(size: 34, weight: .regular))
                    .foregroundStyle(Palette.ink)
                    .padding(.bottom, 6)

                valueLine
                    .padding(.bottom, 14)

                DirectionChip(direction: metric.direction, isGoodNews: metric.isGoodNews)
                    .padding(.bottom, 10)

                Text(metric.detailNote ?? metric.note)
                    .font(.title3)
                    .italic()
                    .foregroundStyle(Palette.ink)
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(.bottom, 20)

                chartCard
                    .padding(.bottom, 16)

                whatThisMeans

                if !metric.correlations.isEmpty {
                    relatedObservations
                        .padding(.top, 20)
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 4)
            .padding(.bottom, 40)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .background(Palette.background)
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: Value

    private var valueLine: some View {
        HStack(alignment: .firstTextBaseline, spacing: 6) {
            Text(metric.displayValue)
                .font(.system(size: 44, weight: .regular))
                .monospacedDigit()
                .foregroundStyle(Palette.ink)
            if !metric.unit.isEmpty {
                Text(metric.unit)
                    .font(.title3)
                    .foregroundStyle(Palette.textSecondary)
            }
        }
    }

    // MARK: Chart

    private var chartCard: some View {
        VStack(spacing: 8) {
            Chart {
                ForEach(indexed, id: \.index) { point in
                    AreaMark(
                        x: .value("Day", point.index),
                        yStart: .value("Low", point.value - metric.bandNoise),
                        yEnd: .value("High", point.value + metric.bandNoise)
                    )
                    .foregroundStyle(lineColor.opacity(0.12))
                    .interpolationMethod(.catmullRom)
                }
                ForEach(indexed, id: \.index) { point in
                    LineMark(
                        x: .value("Day", point.index),
                        y: .value("Value", point.value)
                    )
                    .foregroundStyle(lineColor)
                    .lineStyle(StrokeStyle(lineWidth: 2, lineCap: .round, lineJoin: .round))
                    .interpolationMethod(.catmullRom)
                }
            }
            .chartXAxis(.hidden)
            .chartYScale(domain: yDomain)
            .chartYAxis {
                AxisMarks(position: .leading) { _ in
                    AxisGridLine().foregroundStyle(Palette.divider)
                }
            }
            .chartLegend(.hidden)
            .frame(height: 180)

            HStack {
                Text("30 days ago")
                Spacer()
                Text("Today")
            }
            .font(.caption)
            .foregroundStyle(Palette.textTertiary)
        }
        .padding(.horizontal, 12)
        .padding(.top, 20)
        .padding(.bottom, 10)
        .frame(maxWidth: .infinity)
        .cardSurface()
    }

    // MARK: What this means

    private var whatThisMeans: some View {
        VStack(alignment: .leading, spacing: 8) {
            SectionLabel("What this means")
            Text(metric.whatItMeans ?? "")
                .font(.subheadline)
                .foregroundStyle(Palette.textSecondary)
                .lineSpacing(3)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface()
    }

    // MARK: Related observations

    private var relatedObservations: some View {
        VStack(alignment: .leading, spacing: 10) {
            SectionLabel("Related observations")
            ForEach(metric.correlations) { correlation in
                HStack(alignment: .top, spacing: 12) {
                    Image(systemName: correlation.confident ? "checkmark.circle" : "clock")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundStyle(correlation.confident ? Palette.good : Palette.textTertiary)
                    Text(correlation.text)
                        .font(.subheadline)
                        .italic(!correlation.confident)
                        .foregroundStyle(correlation.confident ? Palette.ink : Palette.textTertiary)
                        .fixedSize(horizontal: false, vertical: true)
                    Spacer(minLength: 0)
                }
                .padding(.horizontal, 18)
                .padding(.vertical, 14)
                .frame(maxWidth: .infinity, alignment: .leading)
                .cardSurface()
            }
        }
    }
}
