import SwiftUI

/// Pill that summarizes a metric's trend direction ("Steady", "Rising", …),
/// colored green for good news and amber for "worth a look."
struct DirectionChip: View {
    let direction: Direction
    var isGoodNews: Bool = true
    var compact: Bool = false

    var body: some View {
        let colors = direction.chipColors(isGoodNews: isGoodNews)
        HStack(spacing: 4) {
            Image(systemName: direction.symbol)
                .font(.system(size: compact ? 9 : 10, weight: .semibold))
            Text(direction.label)
                .font(compact ? .caption2 : .caption)
                .fontWeight(.medium)
        }
        .foregroundStyle(colors.fg)
        .padding(.horizontal, compact ? 7 : 10)
        .padding(.vertical, compact ? 3 : 4)
        .background(colors.bg, in: .capsule)
        .accessibilityElement()
        .accessibilityLabel("Direction: \(direction.label)")
    }
}
