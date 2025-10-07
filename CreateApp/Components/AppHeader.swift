//
//  AppHeader.swift
//  CreateApp
//
//  Created on 10/7/2025.
//

import SwiftUI

struct AppHeader: View {
    let showBorder: Bool
    let profileImageUrl: String
    let colorScheme: ColorScheme
    
    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Button(action: {}) {
                    Image(systemName: "line.3.horizontal")
                        .font(.system(size: 22))
                        .foregroundColor(.adaptiveNavy(for: colorScheme))
                }
                
                Spacer()
                
                ZStack(alignment: .bottomTrailing) {
                    AsyncImage(url: URL(string: profileImageUrl)) { image in
                        image
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                    } placeholder: {
                        Circle()
                            .fill(Color.gray.opacity(0.3))
                    }
                    .frame(width: 32, height: 32)
                    .clipShape(Circle())
                    
                    Circle()
                        .fill(Color.statusGreen)
                        .frame(width: 12, height: 12)
                        .overlay(
                            Circle()
                                .stroke(Color.adaptiveBackground(for: colorScheme), lineWidth: 2)
                        )
                        .offset(x: 2, y: 2)
                }
            }
            .padding(.horizontal, 24)
            .padding(.vertical, 16)
            .frame(height: 64)
            .background(Color.adaptiveBackground(for: colorScheme))
            
            if showBorder {
                Divider()
                    .background(Color.adaptiveBorderGrey(for: colorScheme))
            }
        }
        .shadow(
            color: Color.black.opacity(showBorder ? 0.1 : 0),
            radius: 4,
            x: 0,
            y: 2
        )
    }
}

#Preview {
    VStack {
        AppHeader(
            showBorder: true,
            profileImageUrl: "https://randomuser.me/api/portraits/men/32.jpg",
            colorScheme: .light
        )
        Spacer()
    }
}
