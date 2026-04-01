import SwiftUI

// MARK: - Theme Enum

enum AppTheme: String, Codable, CaseIterable, Identifiable {
    case system
    case dark
    case light

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .system: "System"
        case .dark: "Dark"
        case .light: "Light"
        }
    }

    var colorScheme: ColorScheme? {
        switch self {
        case .system: nil
        case .dark: .dark
        case .light: .light
        }
    }
}

// MARK: - CalcFlow Design Tokens

enum CalcFlowColors {
    static let background = Color("Background", bundle: nil)
    static let surfacePrimary = Color("SurfacePrimary", bundle: nil)
    static let surfaceSecondary = Color("SurfaceSecondary", bundle: nil)

    // Fallback colors when asset catalog colors aren't set up
    static let backgroundDark = Color(red: 0.08, green: 0.08, blue: 0.10)
    static let surfaceDark = Color(red: 0.14, green: 0.14, blue: 0.16)
    static let surfaceLight = Color(red: 0.95, green: 0.95, blue: 0.97)

    static let numericButton = Color(red: 0.20, green: 0.20, blue: 0.22)
    static let operatorButton = Color.orange
    static let utilityButton = Color(red: 0.28, green: 0.28, blue: 0.30)

    static let numericButtonLight = Color(red: 0.92, green: 0.92, blue: 0.94)
    static let utilityButtonLight = Color(red: 0.82, green: 0.82, blue: 0.85)

    static let textPrimary = Color.white
    static let textSecondary = Color.gray
    static let textOnOperator = Color.white
    static let accent = Color.orange
    static let error = Color.red.opacity(0.8)
    static let success = Color.green.opacity(0.8)
}

enum CalcFlowTypography {
    static let resultFont: Font = .system(size: 48, weight: .bold, design: .rounded)
    static let expressionFont: Font = .system(size: 24, weight: .semibold, design: .monospaced)
    static let keypadFont: Font = .system(size: 28, weight: .medium, design: .rounded)
    static let keypadSmallFont: Font = .system(size: 22, weight: .medium, design: .rounded)
    static let captionFont: Font = .system(size: 14, weight: .regular, design: .rounded)
    static let historyResultFont: Font = .system(size: 20, weight: .semibold, design: .rounded)
    static let historyExpressionFont: Font = .system(size: 15, weight: .regular, design: .monospaced)
}

enum CalcFlowLayout {
    static let buttonSpacing: CGFloat = 12
    static let buttonCornerRadius: CGFloat = 20
    static let displayPadding: CGFloat = 20
    static let screenPadding: CGFloat = 16
    static let minTouchTarget: CGFloat = 44
}
