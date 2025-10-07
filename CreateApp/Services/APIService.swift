//
//  APIService.swift
//  CreateApp
//
//  Created on 10/7/2025.
//

import Foundation

class APIService {
    static let shared = APIService()
    private let baseURL = "http://localhost:3000" // Update with your actual API URL
    
    private init() {}
    
    // MARK: - People API
    
    func fetchPeople(limit: Int = 20, search: String? = nil, filter: String? = nil) async throws -> PeopleResponse {
        var components = URLComponents(string: "\(baseURL)/api/people")!
        var queryItems = [URLQueryItem(name: "limit", value: "\(limit)")]
        
        if let search = search, !search.isEmpty {
            queryItems.append(URLQueryItem(name: "search", value: search))
        }
        
        if let filter = filter {
            queryItems.append(URLQueryItem(name: "filter", value: filter))
        }
        
        components.queryItems = queryItems
        
        let (data, response) = try await URLSession.shared.data(from: components.url!)
        
        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw APIError.invalidResponse
        }
        
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        return try decoder.decode(PeopleResponse.self, from: data)
    }
    
    func fetchPerson(id: String) async throws -> Person {
        let url = URL(string: "\(baseURL)/api/people/\(id)")!
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw APIError.invalidResponse
        }
        
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        return try decoder.decode(Person.self, from: data)
    }
    
    func createPerson(_ person: Person) async throws -> Person {
        let url = URL(string: "\(baseURL)/api/people")!
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .iso8601
        request.httpBody = try encoder.encode(person)
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 || httpResponse.statusCode == 201 else {
            throw APIError.invalidResponse
        }
        
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        return try decoder.decode(Person.self, from: data)
    }
    
    // MARK: - AI Assistant API
    
    func sendChatMessage(personId: String, messages: [ChatMessage]) async throws -> AsyncThrowingStream<String, Error> {
        let url = URL(string: "\(baseURL)/api/ai/chat")!
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        let payload: [String: Any] = [
            "personId": personId,
            "messages": messages.map { ["role": $0.role.rawValue, "content": $0.content] }
        ]
        
        request.httpBody = try JSONSerialization.data(withJSONObject: payload)
        
        return AsyncThrowingStream { continuation in
            Task {
                do {
                    let (bytes, response) = try await URLSession.shared.bytes(for: request)
                    
                    guard let httpResponse = response as? HTTPURLResponse,
                          httpResponse.statusCode == 200 else {
                        continuation.finish(throwing: APIError.invalidResponse)
                        return
                    }
                    
                    for try await line in bytes.lines {
                        if line.hasPrefix("data: ") {
                            let chunk = String(line.dropFirst(6))
                            if chunk != "[DONE]" {
                                continuation.yield(chunk)
                            }
                        }
                    }
                    
                    continuation.finish()
                } catch {
                    continuation.finish(throwing: error)
                }
            }
        }
    }
}

enum APIError: Error {
    case invalidResponse
    case networkError
    case decodingError
}
