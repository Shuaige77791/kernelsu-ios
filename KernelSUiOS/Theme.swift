import SwiftUI
import UIKit

/// Material 3 style palette adapted for iOS.
enum KSU {
    static func dyn(_ light: UInt32, _ dark: UInt32) -> Color {
        Color(UIColor { trait in
            let hex = trait.userInterfaceStyle == .dark ? dark : light
            return UIColor(
                red: CGFloat((hex >> 16) & 0xFF) / 255.0,
                green: CGFloat((hex >> 8) & 0xFF) / 255.0,
                blue: CGFloat(hex & 0xFF) / 255.0,
                alpha: 1.0
            )
        })
    }

    static let primary = dyn(0x6750A4, 0xD0BCFF)
    static let onPrimary = dyn(0xFFFFFF, 0x381E72)
    static let primaryContainer = dyn(0xEADDFF, 0x4F378B)
    static let onPrimaryContainer = dyn(0x21005D, 0xEADDFF)
    static let secondaryContainer = dyn(0xE8DEF8, 0x4A4458)
    static let onSecondaryContainer = dyn(0x1D192B, 0xE8DEF8)
    static let tertiaryContainer = dyn(0xFFD8E4, 0x633B48)
    static let onTertiaryContainer = dyn(0x31111D, 0xFFD8E4)
    static let error = dyn(0xB3261E, 0xF2B8B5)
    static let onError = dyn(0xFFFFFF, 0x601410)
    static let errorContainer = dyn(0xF9DEDC, 0x8C1D18)
    static let onErrorContainer = dyn(0x410E0B, 0xF9DEDC)
    static let background = dyn(0xFEF7FF, 0x141218)
    static let onBackground = dyn(0x1D1B20, 0xE6E0E9)
    static let surface = dyn(0xFEF7FF, 0x141218)
    static let onSurface = dyn(0x1D1B20, 0xE6E0E9)
    static let surfaceContainerLow = dyn(0xF7F2FA, 0x1D1B20)
    static let surfaceContainer = dyn(0xF3EDF7, 0x211F26)
    static let surfaceContainerHigh = dyn(0xECE6F0, 0x2B2930)
    static let surfaceVariant = dyn(0xE7E0EC, 0x49454F)
    static let onSurfaceVariant = dyn(0x49454F, 0xCAC4D0)
    static let outline = dyn(0x79747E, 0x938F99)
    static let outlineVariant = dyn(0xCAC4D0, 0x49454F)
}
