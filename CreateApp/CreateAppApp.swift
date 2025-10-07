//
//  CreateAppApp.swift
//  CreateApp
//
//  Created on 10/7/2025.
//

import SwiftUI

@main
struct CreateAppApp: App {
    @StateObject private var appState = AppState()
    @StateObject private var themeManager = ThemeManager()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(appState)
                .environmentObject(themeManager)
                .preferredColorScheme(themeManager.colorScheme)
        }
    }
}
