import SwiftUI

// MARK: - Color palette
//
// The Figma design uses a fixed, warm "editorial" palette rather than the
// iOS system semantic colors, so these are intentionally explicit hex values.
// (Phase 1 pins the app to a light appearance — see `RootView` — so they read
// the same regardless of the system Dark Mode setting.)

extension Color {
    init(hex: UInt32) {
        let r = Double((hex >> 16) & 0xFF) / 255
        let g = Double((hex >> 8) & 0xFF) / 255
        let b = Double(hex & 0xFF) / 255
        self.init(red: r, green: g, blue: b)
    }
}

enum Palette {
    static let background   = Color(hex: 0xF7F4EF) // warm cream screen background
    static let card         = Color.white
    static let accent       = Color(hex: 0xDF7C3A) // warm orange — primary tint

    static let ink          = Color(hex: 0x1C1816) // primary text
    static let textSecondary = Color(hex: 0x6B6460)
    static let textTertiary  = Color(hex: 0xA09890)

    static let good         = Color(hex: 0x3D7A52) // "good news" green
    static let steady       = Color(hex: 0x4A7060) // "holding steady" green
    static let amber        = Color(hex: 0xC4982A) // "worth a look"
    static let amberInk     = Color(hex: 0x8A6020)

    static let goodBg       = Color(hex: 0xEBF3EE)
    static let steadyBg     = Color(hex: 0xEEF2EF)
    static let amberBg      = Color(hex: 0xFDF4E3)
    static let neutralBg    = Color(hex: 0xF0EDE8)

    static let divider      = Color(hex: 0xF0EDE8)
    static let ringTrack    = Color(hex: 0xE8E0D8)
    static let mutedSurface = Color(hex: 0xF5F1EC)
}

// MARK: - Card surface

private struct CardSurface: ViewModifier {
    var cornerRadius: CGFloat = 12
    func body(content: Content) -> some View {
        content
            .background(Palette.card, in: .rect(cornerRadius: cornerRadius))
            .shadow(color: Palette.ink.opacity(0.06), radius: 4, x: 0, y: 1)
    }
}

extension View {
    /// White rounded card with the design's soft drop shadow.
    func cardSurface(cornerRadius: CGFloat = 12) -> some View {
        modifier(CardSurface(cornerRadius: cornerRadius))
    }
}

// MARK: - Eyebrow / section label

/// The uppercase, letter-spaced label used above every section.
struct SectionLabel: View {
    let text: String
    init(_ text: String) { self.text = text }
    var body: some View {
        Text(text.uppercased())
            .font(.caption)
            .fontWeight(.semibold)
            .tracking(0.9)
            .foregroundStyle(Palette.textTertiary)
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}
