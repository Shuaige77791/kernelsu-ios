import SwiftUI
import UIKit

/// Miuix (HyperOS-style) palette taken from compose-miuix-ui/miuix default light/dark
/// color schemes, plus KernelSU's static status/notice card colors.
enum KSU {
    static func dyn(_ light: UInt32, _ dark: UInt32, lightAlpha: Double = 1, darkAlpha: Double = 1) -> Color {
        Color(UIColor { trait in
            let isDark = trait.userInterfaceStyle == .dark
            let hex = isDark ? dark : light
            let alpha = isDark ? darkAlpha : lightAlpha
            return UIColor(
                red: CGFloat((hex >> 16) & 0xFF) / 255.0,
                green: CGFloat((hex >> 8) & 0xFF) / 255.0,
                blue: CGFloat(hex & 0xFF) / 255.0,
                alpha: CGFloat(alpha)
            )
        })
    }

    // MARK: Accent & containers
    static let primary = dyn(0x3482FF, 0x277AF7)
    static let onPrimary = Color.white
    static let primaryContainer = dyn(0x5D9BFF, 0x338FE4)
    static let tertiaryContainer = dyn(0xEAF2FF, 0x2B3B54)
    static let onTertiaryContainer = dyn(0x3482FF, 0x4788FF)
    static let error = dyn(0xE94634, 0xF12522)
    static let errorContainer = dyn(0xFDF6F4, 0x2E0603)
    static let onErrorContainer = dyn(0x410002, 0xFFDAD6)
    static let secondaryContainer = dyn(0xF0F0F0, 0x434343)
    static let onSecondaryContainer = dyn(0xA9A9A9, 0x8E8E8E)

    // MARK: Page & cards
    static let surface = dyn(0xF7F7F7, 0x000000)              // page background
    static let surfaceContainer = dyn(0xFFFFFF, 0x242424)    // card background
    static let surfaceContainerHigh = dyn(0xF0F0F0, 0x292929)
    static let surfaceContainerHighest = dyn(0xE8E8E8, 0x2D2D2D)

    static let onSurface = dyn(0x000000, 0xF2F2F2)
    static let onSurfaceSecondary = dyn(0x000000, 0xFFFFFF, lightAlpha: 0.80, darkAlpha: 0.80)
    static let onSurfaceVariantSummary = dyn(0x000000, 0xFFFFFF, lightAlpha: 0.60, darkAlpha: 0.50)
    static let onSurfaceVariantActions = dyn(0x000000, 0xFFFFFF, lightAlpha: 0.40, darkAlpha: 0.40)
    static let outline = dyn(0xD9D9D9, 0x404040)
    static let dividerLine = dyn(0xE0E0E0, 0x393939)

    // MARK: KernelSU static cards
    static let statusCard = dyn(0xDFFAE4, 0x1A3825)
    static let statusCheck = dyn(0x36D167, 0x36D167)
    static let noticeBackground = dyn(0xFFF0DB, 0x3E2F1B)
    static let noticeText = dyn(0xF5A623, 0xF5A623)

    // MARK: Glass effect (top bar buttons / floating navigation bar)
    static let glassFill = dyn(0xFFFFFF, 0xFFFFFF, lightAlpha: 0.60, darkAlpha: 0.10)
    static let glassStrong = dyn(0xFFFFFF, 0x1F1F1F, lightAlpha: 0.80, darkAlpha: 0.72)
    static let glassStroke = dyn(0xFFFFFF, 0xFFFFFF, lightAlpha: 0.80, darkAlpha: 0.14)
}
