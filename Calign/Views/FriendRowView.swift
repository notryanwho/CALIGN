//
//  FriendRowView.swift
//  Calign
//
//  Created by Ryan Wu on 10/21/25.
//

import SwiftUI

struct FriendRowView: View {
    let friend: Friend
    @State private var showingCalendar = false
    
    var body: some View {
        Button {
            showingCalendar = true
        } label: {
            HStack(spacing: 12) {
                // Profile Image
                profileImageView
                
                // Name and Status
                VStack(alignment: .leading, spacing: 4) {
                    Text(friend.name)
                        .font(.headline)
                        .foregroundColor(.primary)
                    
                    HStack(spacing: 6) {
                        statusDot
                        Text(statusText)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }
                
                Spacer()
                
                // Calendar Icon
                Image(systemName: "calendar")
                    .font(.title3)
                    .foregroundColor(.blue)
            }
            .padding(.vertical, 8)
        }
        .buttonStyle(.plain)
        .sheet(isPresented: $showingCalendar) {
            FriendCalendarView(friend: friend)
        }
    }
    
    private var profileImageView: some View {
        Group {
            if let urlString = friend.profileImageURL,
               let url = URL(string: urlString) {
                AsyncImage(url: url) { image in
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                } placeholder: {
                    Circle()
                        .fill(Color.gray.opacity(0.3))
                        .overlay(
                            Image(systemName: "person.fill")
                                .foregroundColor(.gray)
                        )
                }
                .frame(width: 50, height: 50)
                .clipShape(Circle())
            } else {
                Circle()
                    .fill(Color.blue.opacity(0.2))
                    .frame(width: 50, height: 50)
                    .overlay(
                        Text(friend.name.prefix(1))
                            .font(.title3)
                            .fontWeight(.semibold)
                            .foregroundColor(.blue)
                    )
            }
        }
    }
    
    private var statusDot: some View {
        Circle()
            .fill(statusColor)
            .frame(width: 8, height: 8)
    }
    
    private var statusText: String {
        switch friend.status {
        case .free:
            return "Free now"
        case .busy:
            return "Busy"
        case .online:
            return "Online"
        case .offline:
            return "Offline"
        }
    }
    
    private var statusColor: Color {
        switch friend.status {
        case .free:
            return .green
        case .busy:
            return .red
        case .online:
            return .blue
        case .offline:
            return .gray
        }
    }
}

#Preview {
    List {
        FriendRowView(friend: Friend(name: "Sarah Chen", school: "Stanford"))
        FriendRowView(friend: Friend(name: "Alex Rodriguez", school: "MIT"))
    }
}


