import SwiftUI

// MARK: - Trend direction

enum Direction: String, Codable, Hashable {
    case steady
    case rising
    case easingDown
    case noData

    var label: String {
        switch self {
        case .steady:     "Steady"
        case .rising:     "Rising"
        case .easingDown: "Easing down"
        case .noData:     "Not enough data"
        }
    }

    /// SF Symbol substituted for the design's text glyphs (◆ ↑ ↓ —).
    var symbol: String {
        switch self {
        case .steady:     "equal"
        case .rising:     "arrow.up"
        case .easingDown: "arrow.down"
        case .noData:     "minus"
        }
    }

    /// Foreground / background for the direction chip.
    func chipColors(isGoodNews: Bool) -> (fg: Color, bg: Color) {
        switch self {
        case .noData:
            (Palette.textTertiary, Palette.neutralBg)
        case .steady:
            (Palette.steady, Palette.steadyBg)
        case .rising, .easingDown:
            isGoodNews ? (Palette.good, Palette.goodBg)
                       : (Palette.amberInk, Palette.amberBg)
        }
    }

    /// Line + band tint used by the sparkline and detail chart.
    func chartColor(isGoodNews: Bool) -> Color {
        switch self {
        case .noData:                 Color(hex: 0xC8C2BC)
        case .steady:                 Palette.steady
        case .rising, .easingDown:    isGoodNews ? Palette.good : Palette.amberInk
        }
    }
}

// MARK: - Correlation / observation

struct Correlation: Identifiable, Hashable {
    let id = UUID()
    let text: String
    let confident: Bool
    var daysRemaining: Int? = nil
}

// MARK: - Metric

struct Metric: Identifiable, Hashable {
    let id: String
    let label: String
    let unit: String
    let displayValue: String
    let rawValue: Double
    let direction: Direction
    let isGoodNews: Bool
    let note: String
    let days: Int
    let hasData: Bool
    let sparklineValues: [Double]
    let bandNoise: Double
    var detailNote: String? = nil
    var whatItMeans: String? = nil
    var correlations: [Correlation] = []
}
