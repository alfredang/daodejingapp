import SwiftUI

/// Central design tokens. Route every color through here so dark mode adapts automatically.
enum Theme {
    /// Brand accent — a calm seal-ink jade/indigo.
    static let accent = Color("AccentColor")

    /// Grouped-card surface.
    static let card = Color(.secondarySystemGroupedBackground)

    /// Screen background.
    static let background = Color(.systemGroupedBackground)

    /// Warm paper tint used behind the original classical text.
    static let scroll = Color(.tertiarySystemGroupedBackground)

    static let cardCorner: CGFloat = 18
}

extension View {
    /// Wrap content in the house grouped-card surface.
    func cardSurface(_ corner: CGFloat = Theme.cardCorner) -> some View {
        self.background(
            Theme.card,
            in: RoundedRectangle(cornerRadius: corner, style: .continuous)
        )
    }
}
