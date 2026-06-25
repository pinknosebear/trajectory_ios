import SwiftUI

/// Circular progress ring with the percentage shown in the center.
struct ProgressRing: View {
    let progress: Double
    var size: CGFloat = 72
    var lineWidth: CGFloat = 5

    private var clamped: Double { min(1, max(0, progress)) }

    var body: some View {
        ZStack {
            Circle()
                .stroke(Palette.ringTrack, lineWidth: lineWidth)
            Circle()
                .trim(from: 0, to: clamped)
                .stroke(Palette.accent, style: StrokeStyle(lineWidth: lineWidth, lineCap: .round))
                .rotationEffect(.degrees(-90))
            Text("\(Int((clamped * 100).rounded()))%")
                .font(.system(size: size * 0.22, weight: .medium))
                .monospacedDigit()
                .foregroundStyle(Palette.ink)
        }
        .frame(width: size, height: size)
        .accessibilityElement()
        .accessibilityLabel("\(Int((clamped * 100).rounded())) percent of health goals on track")
    }
}
