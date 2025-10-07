//
//  HomeView.swift
//  CreateApp
//
//  Created on 10/7/2025.
//

import SwiftUI

struct HomeView: View {
    @EnvironmentObject var appState: AppState
    @Environment(\.colorScheme) var colorScheme
    @State private var showScrollBorder = false
    @State private var isRefreshing = false
    
    var upcomingBirthdays: [Person] {
        appState.people.filter { $0.daysUntilBirthday <= 30 }.sorted { $0.daysUntilBirthday < $1.daysUntilBirthday }
    }
    
    var todaysBirthdays: [Person] {
        appState.people.filter { $0.isToday }
    }
    
    var thisWeekBirthdays: [Person] {
        appState.people.filter { $0.isThisWeek }
    }
    
    var body: some View {
        NavigationView {
            ZStack(alignment: .top) {
                Color.adaptiveBackground(for: colorScheme)
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 24) {
                        // Greeting Section
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Hello, Welcome!")
                                .font(.system(size: 28, weight: .bold))
                                .foregroundColor(.adaptiveNavy(for: colorScheme))
                            
                            Text("You have \(upcomingBirthdays.count) upcoming birthdays")
                                .font(.system(size: 15))
                                .foregroundColor(.adaptiveLightGrey(for: colorScheme))
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, 24)
                        .padding(.top, 24)
                        
                        // Stats Cards
                        HStack(spacing: 12) {
                            StatCard(
                                title: "Today",
                                value: "\(todaysBirthdays.count)",
                                icon: "calendar.badge.clock",
                                color: .statusGreen,
                                colorScheme: colorScheme
                            )
                            
                            StatCard(
                                title: "This Week",
                                value: "\(thisWeekBirthdays.count)",
                                icon: "calendar",
                                color: .primaryBlue,
                                colorScheme: colorScheme
                            )
                            
                            StatCard(
                                title: "Total",
                                value: "\(appState.people.count)",
                                icon: "person.2.fill",
                                color: .purple,
                                colorScheme: colorScheme
                            )
                        }
                        .padding(.horizontal, 24)
                        
                        // Quick Actions
                        VStack(alignment: .leading, spacing: 16) {
                            Text("Quick Actions")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(.adaptiveNavy(for: colorScheme))
                                .padding(.horizontal, 24)
                            
                            VStack(spacing: 12) {
                                QuickActionRow(
                                    icon: "person.badge.plus",
                                    title: "Add Birthday",
                                    description: "Track a new person's birthday",
                                    colorScheme: colorScheme
                                )
                                
                                QuickActionRow(
                                    icon: "gift.fill",
                                    title: "Gift Ideas",
                                    description: "Get AI-powered suggestions",
                                    colorScheme: colorScheme
                                )
                                
                                QuickActionRow(
                                    icon: "bell.badge.fill",
                                    title: "Reminders",
                                    description: "Manage your notifications",
                                    colorScheme: colorScheme
                                )
                            }
                            .padding(.horizontal, 24)
                        }
                        
                        // Upcoming Birthdays
                        if !upcomingBirthdays.isEmpty {
                            VStack(alignment: .leading, spacing: 16) {
                                HStack {
                                    Text("Upcoming Birthdays")
                                        .font(.system(size: 18, weight: .semibold))
                                        .foregroundColor(.adaptiveNavy(for: colorScheme))
                                    
                                    Spacer()
                                    
                                    Button(action: {}) {
                                        Text("See All")
                                            .font(.system(size: 14, weight: .medium))
                                            .foregroundColor(.primaryBlue)
                                    }
                                }
                                .padding(.horizontal, 24)
                                
                                ScrollView(.horizontal, showsIndicators: false) {
                                    HStack(spacing: 12) {
                                        ForEach(upcomingBirthdays.prefix(5)) { person in
                                            PersonCardHorizontal(person: person, colorScheme: colorScheme)
                                        }
                                    }
                                    .padding(.horizontal, 24)
                                }
                            }
                        }
                        
                        Spacer(minLength: 100)
                    }
                }
                .refreshable {
                    await appState.refreshPeople()
                }
                
                // App Header
                AppHeader(
                    showBorder: showScrollBorder,
                    profileImageUrl: "https://randomuser.me/api/portraits/men/32.jpg",
                    colorScheme: colorScheme
                )
            }
            .navigationBarHidden(true)
        }
        .task {
            if appState.people.isEmpty {
                await appState.fetchPeople()
            }
        }
    }
}

// MARK: - Supporting Views

struct StatCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color
    let colorScheme: ColorScheme
    
    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.system(size: 24))
                .foregroundColor(color)
            
            Text(value)
                .font(.system(size: 24, weight: .bold))
                .foregroundColor(.adaptiveNavy(for: colorScheme))
            
            Text(title)
                .font(.system(size: 12))
                .foregroundColor(.adaptiveLightGrey(for: colorScheme))
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 20)
        .background(Color.adaptiveCardBackground(for: colorScheme))
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
    }
}

struct QuickActionRow: View {
    let icon: String
    let title: String
    let description: String
    let colorScheme: ColorScheme
    
    var body: some View {
        Button(action: {}) {
            HStack(spacing: 16) {
                Image(systemName: icon)
                    .font(.system(size: 24))
                    .foregroundColor(.primaryBlue)
                    .frame(width: 48, height: 48)
                    .background(Color.primaryBlue.opacity(0.1))
                    .cornerRadius(12)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.adaptiveNavy(for: colorScheme))
                    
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
            .background(Color.adaptiveCardBackground(for: colorScheme))
            .cornerRadius(12)
            .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
        }
    }
}

struct PersonCardHorizontal: View {
    let person: Person
    let colorScheme: ColorScheme
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            AsyncImage(url: person.photoUrl.flatMap { URL(string: $0) }) { image in
                image
                    .resizable()
                    .aspectRatio(contentMode: .fill)
            } placeholder: {
                Circle()
                    .fill(Color.gray.opacity(0.3))
            }
            .frame(width: 64, height: 64)
            .clipShape(Circle())
            
            VStack(alignment: .leading, spacing: 4) {
                Text(person.name)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(.adaptiveNavy(for: colorScheme))
                    .lineLimit(1)
                
                Text(person.birthdayDisplay)
                    .font(.system(size: 13))
                    .foregroundColor(.adaptiveLightGrey(for: colorScheme))
                
                if person.daysUntilBirthday == 0 {
                    Text("Today! 🎉")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundColor(.statusGreen)
                } else {
                    Text("In \(person.daysUntilBirthday) days")
                        .font(.system(size: 12))
                        .foregroundColor(.primaryBlue)
                }
            }
        }
        .frame(width: 140)
        .padding(16)
        .background(Color.adaptiveCardBackground(for: colorScheme))
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
    }
}

#Preview {
    HomeView()
        .environmentObject(AppState())
        .environmentObject(ThemeManager())
}
