//
//  BirthdaysView.swift
//  CreateApp
//
//  Created on 10/7/2025.
//

import SwiftUI

struct BirthdaysView: View {
    @EnvironmentObject var appState: AppState
    @Environment(\.colorScheme) var colorScheme
    @State private var searchText = ""
    @State private var selectedFilter = "all"
    @State private var showScrollBorder = false
    
    let filters = [
        ("all", "All"),
        ("this_week", "This Week"),
        ("this_month", "This Month"),
        ("unmuted", "Active")
    ]
    
    var filteredPeople: [Person] {
        var result = appState.people
        
        // Apply search filter
        if !searchText.isEmpty {
            result = result.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
        }
        
        // Apply category filter
        switch selectedFilter {
        case "this_week":
            result = result.filter { $0.isThisWeek || $0.isToday }
        case "this_month":
            result = result.filter { $0.isThisMonth }
        case "unmuted":
            result = result.filter { !$0.isMuted }
        default:
            break
        }
        
        return result.sorted { $0.daysUntilBirthday < $1.daysUntilBirthday }
    }
    
    var body: some View {
        NavigationView {
            ZStack(alignment: .top) {
                Color.adaptiveBackground(for: colorScheme)
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Search Bar
                    HStack(spacing: 12) {
                        HStack(spacing: 12) {
                            Image(systemName: "magnifyingglass")
                                .foregroundColor(.adaptiveLightGrey(for: colorScheme))
                            
                            TextField("Search birthdays...", text: $searchText)
                                .font(.system(size: 15))
                                .foregroundColor(.adaptiveNavy(for: colorScheme))
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 12)
                        .background(Color.adaptiveCardBackground(for: colorScheme))
                        .cornerRadius(12)
                        
                        Button(action: {}) {
                            Image(systemName: "line.3.horizontal.decrease.circle")
                                .font(.system(size: 24))
                                .foregroundColor(.primaryBlue)
                        }
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 100)
                    .padding(.bottom, 16)
                    
                    // Filters
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            ForEach(filters, id: \.0) { filter in
                                FilterChip(
                                    title: filter.1,
                                    isSelected: selectedFilter == filter.0,
                                    colorScheme: colorScheme
                                ) {
                                    selectedFilter = filter.0
                                }
                            }
                        }
                        .padding(.horizontal, 24)
                    }
                    .padding(.bottom, 16)
                    
                    // People List
                    ScrollView {
                        LazyVStack(spacing: 12) {
                            ForEach(filteredPeople) { person in
                                PersonCard(person: person, colorScheme: colorScheme)
                            }
                        }
                        .padding(.horizontal, 24)
                        .padding(.bottom, 100)
                    }
                    .refreshable {
                        await appState.refreshPeople()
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
        }
        .task {
            if appState.people.isEmpty {
                await appState.fetchPeople()
            }
        }
    }
}

// MARK: - Supporting Views

struct FilterChip: View {
    let title: String
    let isSelected: Bool
    let colorScheme: ColorScheme
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(isSelected ? .white : .adaptiveNavy(for: colorScheme))
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(isSelected ? Color.primaryBlue : Color.adaptiveCardBackground(for: colorScheme))
                .cornerRadius(20)
                .shadow(color: Color.black.opacity(0.05), radius: 4, x: 0, y: 2)
        }
    }
}

struct PersonCard: View {
    let person: Person
    let colorScheme: ColorScheme
    
    var body: some View {
        Button(action: {}) {
            HStack(spacing: 16) {
                // Profile Image
                AsyncImage(url: person.photoUrl.flatMap { URL(string: $0) }) { image in
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                } placeholder: {
                    Circle()
                        .fill(Color.gray.opacity(0.3))
                }
                .frame(width: 56, height: 56)
                .clipShape(Circle())
                
                // Person Info
                VStack(alignment: .leading, spacing: 4) {
                    Text(person.name)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.adaptiveNavy(for: colorScheme))
                    
                    Text(person.birthdayDisplay)
                        .font(.system(size: 14))
                        .foregroundColor(.adaptiveLightGrey(for: colorScheme))
                    
                    if let relationship = person.relationship {
                        Text(relationship)
                            .font(.system(size: 12))
                            .foregroundColor(.adaptiveLightGrey(for: colorScheme))
                    }
                }
                
                Spacer()
                
                // Days Until Birthday
                VStack(alignment: .trailing, spacing: 4) {
                    if person.isToday {
                        Text("Today!")
                            .font(.system(size: 14, weight: .bold))
                            .foregroundColor(.statusGreen)
                        Text("🎉")
                            .font(.system(size: 20))
                    } else {
                        Text("\(person.daysUntilBirthday)")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(.primaryBlue)
                        Text("days")
                            .font(.system(size: 12))
                            .foregroundColor(.adaptiveLightGrey(for: colorScheme))
                    }
                }
                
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

#Preview {
    BirthdaysView()
        .environmentObject(AppState())
        .environmentObject(ThemeManager())
}
