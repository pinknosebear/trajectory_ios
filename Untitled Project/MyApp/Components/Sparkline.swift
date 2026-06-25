import SwiftUI
import Charts

/// Small line chart with a soft "noise band" around it, used inside trend cards.
/// The band is ± `bandNoise` around each value, the same visual the design uses
/// to communicate "this much wobble is just normal day-to-day variation."
struct Sparkline: View {
    let values: [Double]
    let bandNoise: Double
    let lineColor: Color
    var width: CGFloat = 96
    var height: CGFloat = 44

    private var indexed: [(index: Int, value: Double)] {
        Array(values.enumerated()).map { ($0.offset, $0.element) }
    }

    private var yDomain: ClosedRange<Double> {
        let lo = (values.min() ?? 0) - bandNoise * 1.4
        let hi = (values.max() ?? 1) + bandNoise * 1.4
        return lo...max(hi, lo + 1)
    }

    var body: some View {
        Chart {
            ForEach(indexed, id: \.index) { point in
                AreaMark(
                    x: .value("Day", point.index),
                    yStart: .value("Low", point.value - bandNoise),
                    yEnd: .value("High", point.value + bandNoise)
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
                .lineStyle(StrokeStyle(lineWidth: 1.5, lineCap: .round, lineJoin: .round))
                .interpolationMethod(.catmullRom)
            }
        }
        .chartXAxis(.hidden)
        .chartYAxis(.hidden)
        .chartYScale(domain: yDomain)
        .chartLegend(.hidden)
        .frame(width: width, height: height)
        .accessibilityHidden(true)
    }
}
