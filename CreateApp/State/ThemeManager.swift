//
//  ThemeManager.swift
//  CreateApp
//
//  Created on 10/7/2025.
//

import SwiftUI

class ThemeManager: ObservableObject {
    @Published var colorScheme: ColorScheme? = nil
    
    func setColorScheme(_ scheme: ColorScheme?) {
        colorScheme = scheme
    }
}

// MARK: - Color Extensions

extension Color {
    // Light mode colors
    static let navy = Color(hex: "0F142B")
    static let primaryBlue = Color(hex: "007BFF")
    static let statusGreen = Color(hex: "17C964")
    static let lightGrey = Color(hex: "8F94A2")
    static let borderGrey = Color(hex: "EDEFF4")
    static let cardBackground = Color(hex: "FFFFFF")
    
    // Dark mode colors
    static let navyDark = Color.white.opacity(0.87)
    static let primaryBlueDark = Color(hex: "4A9EFF")
    static let statusGreenDark = Color(hex: "2DD55B")
    static let lightGreyDark = Color.white.opacity(0.65)
    static let borderGreyDark = Color(hex: "2A2A2A")
    static let cardBackgroundDark = Color(hex: "1E1E1E")
    
    // Adaptive colors
    static func adaptiveNavy(for colorScheme: ColorScheme) -> Color {
        colorScheme == .dark ? navyDark : navy
    }
    
    static func adaptivePrimaryBlue(for colorScheme: ColorScheme) -> Color {
        colorScheme == .dark ? primaryBlueDark : primaryBlue
    }
    
    static func adaptiveStatusGreen(for colorScheme: ColorScheme) -> Color {
        colorScheme == .dark ? statusGreenDark : statusGreen
    }
    
    static func adaptiveLightGrey(for colorScheme: ColorScheme) -> Color {
        colorScheme == .dark ? lightGreyDark : lightGrey
    }
    
    static func adaptiveBorderGrey(for colorScheme: ColorScheme) -> Color {
        colorScheme == .dark ? borderGreyDark : borderGrey
    }
    
    static func adaptiveCardBackground(for colorScheme: ColorScheme) -> Color {
        colorScheme == .dark ? cardBackgroundDark : cardBackground
    }
    
    static func adaptiveBackground(for colorScheme: ColorScheme) -> Color {
        colorScheme == .dark ? Color(hex: "121212") : .white
    }
    
    // Helper to create color from hex
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (1, 1, 1, 0)
        }

        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
