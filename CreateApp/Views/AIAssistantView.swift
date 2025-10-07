//
//  AIAssistantView.swift
//  CreateApp
//
//  Created on 10/7/2025.
//

import SwiftUI

struct AIAssistantView: View {
    @EnvironmentObject var appState: AppState
    @Environment(\.colorScheme) var colorScheme
    @State private var messages: [ChatMessage] = []
    @State private var inputText = ""
    @State private var streamingMessage = ""
    @State private var isLoading = false
    @State private var selectedPersonId: String?
    @State private var showScrollBorder = false
    
    var body: some View {
        NavigationView {
            ZStack(alignment: .top) {
                Color.adaptiveBackground(for: colorScheme)
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Person Selection
                    if selectedPersonId == nil {
                        personSelectionView
                    } else {
                        chatView
                    }
                }
                
                // App Header
                AIAssistantHeader(
                    showBorder: showScrollBorder,
                    colorScheme: colorScheme,
                    onBackPress: {
                        if selectedPersonId != nil {
                            selectedPersonId = nil
                            messages = []
                            streamingMessage = ""
                        }
                    }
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
    
    // MARK: - Person Selection View
    
    private var personSelectionView: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Title
                VStack(spacing: 8) {
                    Image(systemName: "heart.fill")
                        .font(.system(size: 48))
                        .foregroundColor(.primaryBlue)
                    
                    Text("AI Gift Helper")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(.adaptiveNavy(for: colorScheme))
                    
                    Text("Select a person to get personalized gift ideas")
                        .font(.system(size: 15))
                        .foregroundColor(.adaptiveLightGrey(for: colorScheme))
                        .multilineTextAlignment(.center)
                }
                .padding(.top, 120)
                .padding(.horizontal, 24)
                
                // People List
                LazyVStack(spacing: 12) {
                    ForEach(appState.people.prefix(10)) { person in
                        Button(action: {
                            selectedPersonId = person.id
                            // Add welcome message
                            messages = [
                                ChatMessage(
                                    role: .assistant,
                                    content: "Hi! I'm here to help you find the perfect gift for \(person.name). Tell me about what they like or ask for suggestions!"
                                )
                            ]
                        }) {
                            PersonSelectionCard(person: person, colorScheme: colorScheme)
                        }
                    }
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 100)
            }
        }
    }
    
    // MARK: - Chat View
    
    private var chatView: some View {
        VStack(spacing: 0) {
            ScrollViewReader { proxy in
                ScrollView {
                    VStack(spacing: 16) {
                        ForEach(messages) { message in
                            MessageBubble(message: message, colorScheme: colorScheme)
                                .id(message.id)
                        }
                        
                        if !streamingMessage.isEmpty {
                            MessageBubble(
                                message: ChatMessage(role: .assistant, content: streamingMessage),
                                colorScheme: colorScheme,
                                isStreaming: true
                            )
                            .id("streaming")
                        }
                        
                        if isLoading && streamingMessage.isEmpty {
                            HStack(spacing: 8) {
                                ProgressView()
                                    .tint(.primaryBlue)
                                Text("Thinking...")
                                    .font(.system(size: 14))
                                    .foregroundColor(.adaptiveLightGrey(for: colorScheme))
                            }
                            .padding()
                            .id("loading")
                        }
                    }
                    .padding(.top, 100)
                    .padding(.horizontal, 16)
                    .padding(.bottom, 16)
                }
                .onChange(of: messages.count) { _ in
                    if let lastMessage = messages.last {
                        withAnimation {
                            proxy.scrollTo(lastMessage.id, anchor: .bottom)
                        }
                    }
                }
                .onChange(of: streamingMessage) { _ in
                    withAnimation {
                        proxy.scrollTo("streaming", anchor: .bottom)
                    }
                }
            }
            
            // Input Bar
            HStack(spacing: 12) {
                TextField("Ask for gift ideas...", text: $inputText)
                    .font(.system(size: 15))
                    .foregroundColor(.adaptiveNavy(for: colorScheme))
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                    .background(Color.adaptiveCardBackground(for: colorScheme))
                    .cornerRadius(24)
                    .frame(height: 40)
                
                Button(action: sendMessage) {
                    Image(systemName: "arrow.up.circle.fill")
                        .font(.system(size: 32))
                        .foregroundColor(inputText.isEmpty ? .gray : .primaryBlue)
                }
                .disabled(inputText.isEmpty || isLoading)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(Color.adaptiveBackground(for: colorScheme))
        }
    }
    
    // MARK: - Actions
    
    private func sendMessage() {
        guard !inputText.isEmpty, let personId = selectedPersonId else { return }
        
        let userMessage = ChatMessage(role: .user, content: inputText)
        messages.append(userMessage)

        _ = inputText
        inputText = ""
        isLoading = true
        streamingMessage = ""
        
        Task {
            do {
                let stream = try await APIService.shared.sendChatMessage(
                    personId: personId,
                    messages: messages
                )
                
                for try await chunk in stream {
                    streamingMessage += chunk
                }
                
                if !streamingMessage.isEmpty {
                    messages.append(ChatMessage(role: .assistant, content: streamingMessage))
                    streamingMessage = ""
                }
                
                isLoading = false
            } catch {
                print("Error sending message: \(error)")
                isLoading = false
                streamingMessage = ""
                messages.append(ChatMessage(
                    role: .assistant,
                    content: "Sorry, I encountered an error. Please try again."
                ))
            }
        }
    }
}

// MARK: - Supporting Views

struct PersonSelectionCard: View {
    let person: Person
    let colorScheme: ColorScheme
    
    var body: some View {
        HStack(spacing: 16) {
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
            
            VStack(alignment: .leading, spacing: 4) {
                Text(person.name)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.adaptiveNavy(for: colorScheme))
                
                Text(person.birthdayDisplay)
                    .font(.system(size: 14))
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

struct MessageBubble: View {
    let message: ChatMessage
    let colorScheme: ColorScheme
    var isStreaming: Bool = false
    
    var body: some View {
        HStack {
            if message.role == .user {
                Spacer()
            }
            
            VStack(alignment: message.role == .user ? .trailing : .leading, spacing: 4) {
                Text(message.content)
                    .font(.system(size: 15))
                    .foregroundColor(message.role == .user ? .white : .adaptiveNavy(for: colorScheme))
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                    .background(
                        message.role == .user ?
                        Color.primaryBlue :
                        Color.adaptiveCardBackground(for: colorScheme)
                    )
                    .cornerRadius(20)
                
                if !isStreaming {
                    Text(message.timestamp, style: .time)
                        .font(.system(size: 11))
                        .foregroundColor(.adaptiveLightGrey(for: colorScheme))
                        .padding(.horizontal, 8)
                }
            }
            .frame(maxWidth: 280, alignment: message.role == .user ? .trailing : .leading)
            
            if message.role == .assistant {
                Spacer()
            }
        }
    }
}

struct AIAssistantHeader: View {
    let showBorder: Bool
    let colorScheme: ColorScheme
    let onBackPress: () -> Void
    
    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Button(action: onBackPress) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(.adaptiveNavy(for: colorScheme))
                        .frame(width: 32, height: 32)
                        .background(Color.adaptiveCardBackground(for: colorScheme))
                        .clipShape(Circle())
                        .shadow(color: Color.black.opacity(0.1), radius: 4, x: 0, y: 2)
                }
                
                Spacer()
                
                Text("AI Gift Helper")
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(.adaptiveNavy(for: colorScheme))
                
                Spacer()
                
                Color.clear
                    .frame(width: 32, height: 32)
            }
            .padding(.horizontal, 24)
            .padding(.vertical, 16)
            .frame(height: 64)
            .background(Color.adaptiveBackground(for: colorScheme))
            
            if showBorder {
                Divider()
            }
        }
    }
}

#Preview {
    AIAssistantView()
        .environmentObject(AppState())
        .environmentObject(ThemeManager())
}
