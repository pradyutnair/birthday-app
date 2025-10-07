//
//  ContentView.swift
//  CreateApp
//
//  Created on 10/7/2025.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var appState: AppState
    @State private var selectedTab: Tab = .home
    
    enum Tab {
        case home
        case birthdays
        case aiAssistant
        case settings
    }
    
    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
                .tag(Tab.home)
            
            BirthdaysView()
                .tabItem {
                    Label("Birthdays", systemImage: "calendar")
                }
                .tag(Tab.birthdays)
            
            AIAssistantView()
                .tabItem {
                    Label("AI Helper", systemImage: "heart.fill")
                }
                .tag(Tab.aiAssistant)
            
            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gearshape.fill")
                }
                .tag(Tab.settings)
        }
        .accentColor(Color.primaryBlue)
    }
}

#Preview {
    ContentView()
        .environmentObject(AppState())
        .environmentObject(ThemeManager())
}
