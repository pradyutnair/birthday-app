//
//  Person.swift
//  CreateApp
//
//  Created on 10/7/2025.
//

import Foundation

struct Person: Identifiable, Codable, Hashable {
    let id: String
    let name: String
    let photoUrl: String?
    let birthday: Date
    let age: Int?
    let relationship: String?
    let notes: String?
    let isMuted: Bool
    let lastGiftIdeas: [String]?
    
    var daysUntilBirthday: Int {
        let calendar = Calendar.current
        let now = Date()
        
        let currentYear = calendar.component(.year, from: now)
        var nextBirthday = calendar.date(
            from: DateComponents(
                year: currentYear,
                month: calendar.component(.month, from: birthday),
                day: calendar.component(.day, from: birthday)
            )
        )!
        
        if nextBirthday < now {
            nextBirthday = calendar.date(byAdding: .year, value: 1, to: nextBirthday)!
        }
        
        let days = calendar.dateComponents([.day], from: now, to: nextBirthday).day ?? 0
        return days
    }
    
    var birthdayDisplay: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM d"
        return formatter.string(from: birthday)
    }
    
    var isToday: Bool {
        daysUntilBirthday == 0
    }
    
    var isThisWeek: Bool {
        daysUntilBirthday <= 7 && daysUntilBirthday > 0
    }
    
    var isThisMonth: Bool {
        daysUntilBirthday <= 30
    }
    
    enum CodingKeys: String, CodingKey {
        case id
        case name
        case photoUrl = "photo_url"
        case birthday
        case age
        case relationship
        case notes
        case isMuted = "is_muted"
        case lastGiftIdeas = "last_gift_ideas"
    }
}

struct PeopleResponse: Codable {
    let people: [Person]
    let total: Int?
}
