//
//  SettingsView.swift
//  CreateApp
//
//  Created on 10/7/2025.
//

import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var themeManager: ThemeManager
    @Environment(\.colorScheme) var colorScheme
    @State private var notificationsEnabled = true
    @State private var locationAccess = false
    @State private var photosAccess = false
    @State private var iCloudSync = false
    @State private var aiOnlineAccess = true
    @State private var showScrollBorder = false
    @State private var showAlert = false
    @State private var alertTitle = ""
    @State private var alertMessage = ""
    
    var body: some View {
        NavigationView {
            ZStack(alignment: .top) {
                Color.adaptiveBackground(for: colorScheme)
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 24) {
                        // Profile Section
                        VStack(spacing: 16) {
                            AsyncImage(url: URL(string: "https://randomuser.me/api/portraits/men/32.jpg")) { image in
                                image
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                            } placeholder: {
                                Circle()
                                    .fill(Color.gray.opacity(0.3))
                            }
                            .frame(width: 80, height: 80)
                            .clipShape(Circle())
                            
                            VStack(spacing: 4) {
                                Text("John Doe")
                                    .font(.system(size: 20, weight: .bold))
                                    .foregroundColor(.adaptiveNavy(for: colorScheme))
                                
                                Text("john.doe@example.com")
                                    .font(.system(size: 14))
                                    .foregroundColor(.adaptiveLightGrey(for: colorScheme))
                            }
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.top, 100)
                        
                        // Settings Sections
                        VStack(spacing: 24) {
                            // Notifications Section
                            SettingsSection(title: "Notifications", colorScheme: colorScheme) {
                                SettingsToggleRow(
                                    icon: "bell.fill",
                                    title: "Push Notifications",
                                    description: "Receive birthday reminders",
                                    isOn: $notificationsEnabled,
                                    colorScheme: colorScheme
                                )
                                
                                SettingsNavigationRow(
                                    icon: "calendar.badge.clock",
                                    title: "Reminder Schedule",
                                    description: "When to receive notifications",
                                    colorScheme: colorScheme,
                                    action: {
                                        showAlertMessage(
                                            title: "Reminder Schedule",
                                            message: "Configure when you receive birthday reminders"
                                        )
                                    }
                                )
                            }
                            
                            // Privacy & Permissions Section
                            SettingsSection(title: "Privacy & Permissions", colorScheme: colorScheme) {
                                SettingsToggleRow(
                                    icon: "photo.fill",
                                    title: "Photos Access",
                                    description: "For profile pictures",
                                    isOn: $photosAccess,
                                    colorScheme: colorScheme
                                )
                                
                                SettingsToggleRow(
                                    icon: "location.fill",
                                    title: "Location Access",
                                    description: "For nearby gift shops",
                                    isOn: $locationAccess,
                                    colorScheme: colorScheme
                                )
                                
                                SettingsNavigationRow(
                                    icon: "shield.fill",
                                    title: "Privacy Policy",
                                    description: "How we protect your data",
                                    colorScheme: colorScheme,
                                    action: {
                                        showAlertMessage(
                                            title: "Privacy Policy",
                                            message: "View our privacy policy"
                                        )
                                    }
                                )
                            }
                            
                            // Data & Sync Section
                            SettingsSection(title: "Data & Sync", colorScheme: colorScheme) {
                                SettingsToggleRow(
                                    icon: "icloud.fill",
                                    title: "iCloud Sync",
                                    description: "Sync across devices",
                                    isOn: $iCloudSync,
                                    colorScheme: colorScheme
                                )
                                
                                SettingsNavigationRow(
                                    icon: "square.and.arrow.down.fill",
                                    title: "Export Data",
                                    description: "Download your birthdays",
                                    colorScheme: colorScheme,
                                    action: {
                                        showAlertMessage(
                                            title: "Export Data",
                                            message: "Export your birthday data to a CSV file"
                                        )
                                    }
                                )
                                
                                SettingsNavigationRow(
                                    icon: "square.and.arrow.up.fill",
                                    title: "Import Data",
                                    description: "Upload from contacts",
                                    colorScheme: colorScheme,
                                    action: {
                                        showAlertMessage(
                                            title: "Import Data",
                                            message: "Import birthdays from your contacts"
                                        )
                                    }
                                )
                            }
                            
                            // AI Assistant Section
                            SettingsSection(title: "AI Assistant", colorScheme: colorScheme) {
                                SettingsToggleRow(
                                    icon: "sparkles",
                                    title: "Online Access",
                                    description: "Better gift suggestions",
                                    isOn: $aiOnlineAccess,
                                    colorScheme: colorScheme
                                )
                            }
                            
                            // Danger Zone Section
                            SettingsSection(title: "Danger Zone", colorScheme: colorScheme) {
                                SettingsNavigationRow(
                                    icon: "trash.fill",
                                    title: "Clear All Data",
                                    description: "Delete all birthdays",
                                    colorScheme: colorScheme,
                                    isDestructive: true,
                                    action: {
                                        showAlertMessage(
                                            title: "Clear All Data",
                                            message: "Are you sure you want to delete all birthdays? This action cannot be undone."
                                        )
                                    }
                                )
                            }
                            
                            // App Info
                            VStack(spacing: 8) {
                                Text("CreateApp")
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundColor(.adaptiveNavy(for: colorScheme))
                                
                                Text("Version 1.0.0")
                                    .font(.system(size: 13))
                                    .foregroundColor(.adaptiveLightGrey(for: colorScheme))
                            }
                            .padding(.top, 16)
                        }
                        .padding(.horizontal, 24)
                        
                        Spacer(minLength: 100)
                    }
                }
                
                // App Header
                AppHeader(
                    showBorder: showScrollBorder,
                    profileImageUrl: "https://randomuser.me/api/portraits/men/32.jpg",
                    colorScheme: colorScheme
                )
            }
            .navigationBarHidden(true)
            .alert(alertTitle, isPresented: $showAlert) {
                Button("OK", role: .cancel) {}
            } message: {
                Text(alertMessage)
            }
        }
    }
    
    private func showAlertMessage(title: String, message: String) {
        alertTitle = title
        alertMessage = message
        showAlert = true
    }
}

// MARK: - Supporting Views

struct SettingsSection<Content: View>: View {
    let title: String
    let colorScheme: ColorScheme
    @ViewBuilder let content: Content
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(.adaptiveLightGrey(for: colorScheme))
                .padding(.horizontal, 8)
            
            VStack(spacing: 0) {
                content
            }
            .background(Color.adaptiveCardBackground(for: colorScheme))
            .cornerRadius(12)
            .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
        }
    }
}

struct SettingsToggleRow: View {
    let icon: String
    let title: String
    let description: String
    @Binding var isOn: Bool
    let colorScheme: ColorScheme
    
    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.system(size: 20))
                .foregroundColor(.primaryBlue)
                .frame(width: 40)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.adaptiveNavy(for: colorScheme))
                
                Text(description)
                    .font(.system(size: 13))
                    .foregroundColor(.adaptiveLightGrey(for: colorScheme))
            }
            
            Spacer()
            
            Toggle("", isOn: $isOn)
                .labelsHidden()
                .tint(.primaryBlue)
        }
        .padding(16)
    }
}

struct SettingsNavigationRow: View {
    let icon: String
    let title: String
    let description: String
    let colorScheme: ColorScheme
    var isDestructive: Bool = false
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 16) {
                Image(systemName: icon)
                    .font(.system(size: 20))
                    .foregroundColor(isDestructive ? .red : .primaryBlue)
                    .frame(width: 40)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(isDestructive ? .red : .adaptiveNavy(for: colorScheme))
                    
                    Text(description)
                        .font(.system(size: 13))
                        .foregroundColor(.adaptiveLightGrey(for: colorScheme))
                }
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.adaptiveLightGrey(for: colorScheme))
            }
            .padding(16)
        }
    }
}

#Preview {
    SettingsView()
        .environmentObject(AppState())
        .environmentObject(ThemeManager())
}
