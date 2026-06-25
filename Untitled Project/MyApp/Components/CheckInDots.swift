import SwiftUI

/// A 1–5 rating row rendered as tappable dots (Mood / Energy / Stress).
struct CheckInDots: View {
    let label: String
    @Binding var value: Int

    var body: some View {
        HStack {
            Text(label)
                .font(.body)
                .foregroundStyle(Palette.ink)
            Spacer()
            HStack(spacing: 10) {
                ForEach(1...5, id: \.self) { i in
                    Button {
                        withAnimation(.snappy(duration: 0.15)) { value = i }
                    } label: {
                        Circle()
                            .fill(i <= value ? Palette.accent : Palette.ringTrack)
                            .frame(width: 30, height: 30)
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("\(label), \(i) of 5")
                    .accessibilityAddTraits(i == value ? .isSelected : [])
                }
            }
        }
        .padding(.vertical, 10)
    }
}
