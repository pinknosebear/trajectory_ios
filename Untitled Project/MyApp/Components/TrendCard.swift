import SwiftUI

/// A single metric row used on both the Today and Trends screens: label, big
/// value, direction chip, and a sparkline. On Trends it is wrapped in a
/// `NavigationLink` (pass `showsChevron: true`); on Today it is read-only.
struct TrendCard: View {
    let metric: Metric
    var showNote: Bool = true
    var showsChevron: Bool = false

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(alignment: .top, spacing: 12) {
                VStack(alignment: .leading, spacing: 0) {
                    Text(metric.label)
                        .font(.footnote)
                        .foregroundStyle(Palette.textSecondary)

                    if metric.hasData {
                        valueLine
                            .padding(.top, 4)
                        DirectionChip(direction: metric.direction,
                                      isGoodNews: metric.isGoodNews,
                                      compact: true)
                            .padding(.top, 10)
                    } else {
                        Text("Not enough data yet")
                            .font(.subheadline)
                            .italic()
                            .foregroundStyle(Palette.textTertiary)
                            .padding(.top, 6)
                    }
                }

                Spacer(minLength: 0)

                HStack(spacing: 8) {
                    if metric.hasData, metric.sparklineValues.count > 1 {
                        Sparkline(values: metric.sparklineValues,
                                  bandNoise: metric.bandNoise,
                                  lineColor: metric.direction.chartColor(isGoodNews: metric.isGoodNews))
                    }
                    if showsChevron {
                        Image(systemName: "chevron.right")
                            .font(.system(size: 13, weight: .medium))
                            .foregroundStyle(Palette.textTertiary)
                    }
                }
            }

            if showNote, !metric.note.isEmpty {
                Text(metric.note)
                    .font(.footnote)
                    .foregroundStyle(metric.hasData ? Palette.textSecondary : Palette.textTertiary)
                    .fixedSize(horizontal: false, vertical: true)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.top, 10)
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface()
    }

    private var valueLine: some View {
        HStack(alignment: .firstTextBaseline, spacing: 4) {
            Text(metric.displayValue)
                .font(.title3)
                .monospacedDigit()
                .foregroundStyle(Palette.ink)
            if !metric.unit.isEmpty {
                Text(metric.unit)
                    .font(.footnote)
                    .foregroundStyle(Palette.textSecondary)
            }
        }
    }
}
