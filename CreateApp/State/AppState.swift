//
//  AppState.swift
//  CreateApp
//
//  Created on 10/7/2025.
//

import Foundation
import SwiftUI

@MainActor
class AppState: ObservableObject {
    @Published var isLoading = false
    @Published var people: [Person] = []
    @Published var selectedPerson: Person?
    @Published var isReady = false
    
    init() {
        Task {
            await initialize()
        }
    }
    
    func initialize() async {
        // Simulate splash screen
        try? await Task.sleep(nanoseconds: 1_000_000_000)
        isReady = true
    }
    
    func fetchPeople(search: String? = nil, filter: String? = nil) async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            let response = try await APIService.shared.fetchPeople(
                limit: 100,
                search: search,
                filter: filter
            )
            people = response.people
        } catch {
            print("Error fetching people: \(error)")
        }
    }
    
    func refreshPeople() async {
        await fetchPeople()
    }
}
