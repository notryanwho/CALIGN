//
//  HomeView.swift
//
//

import SwiftUI
import SwiftData

struct HomeView: View {
    @Query(filter: #Predicate<Alert> { $0.statusRaw == "unread" }) private var unreadAlerts: [Alert]
    @Query private var friends: [Friend]
    @Query private var suggestedConnections: [SuggestedConnection]
    
    var body: some View {
        NavigationStack {
            ZStack {
                // Dark background
                Color(.black)
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 0) {
                        // Header
                        headerSection
                            .padding(.horizontal)
                            .padding(.top, 8)
                        
                        // Search Bar
                        searchBarSection
                            .padding(.horizontal)
                            .padding(.top, 20)
                        
                        // Action Buttons
                        actionButtonsSection
                            .padding(.horizontal)
                            .padding(.top, 20)
                        
                        // Your Circle Section
                        yourCircleSection
                            .padding(.top, 32)
                        
                        // People You May Know Section
                        peopleYouMayKnowSection
                            .padding(.top, 32)
                            .padding(.bottom, 100)
                    }
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    EmptyView()
                }
            }
        }
    }
    
    private var headerSection: some View {
        HStack {
            // App Logo & Name
            HStack(spacing: 12) {
                ZStack {
                    Circle()
                        .fill(Color.blue)
                        .frame(width: 40, height: 40)
                    
                    Image(systemName: "calendar")
                        .foregroundColor(.white)
                        .font(.title3)
                }
                
                VStack(alignment: .leading, spacing: 2) {
                    Text("SyncUp")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                    
                    Text("Find your crew")
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.7))
                }
            }
            
            Spacer()
            
            // Notifications
            ZStack(alignment: .topTrailing) {
                Button {
                    // Navigate to alerts
                } label: {
                    Image(systemName: "bell")
                        .font(.title3)
                        .foregroundColor(.white)
                }
                
                if unreadAlerts.count > 0 {
                    Circle()
                        .fill(Color.red)
                        .frame(width: 18, height: 18)
                        .overlay(
                            Text("\(unreadAlerts.count)")
                                .font(.caption2)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                        )
                        .offset(x: 8, y: -8)
                }
            }
        }
    }
    
    private var searchBarSection: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.white.opacity(0.7))
                .padding(.leading, 12)
            
            Text("Find friends, events...")
                .foregroundColor(.gray)
            
            Spacer()
        }
        .padding(.vertical, 12)
        .padding(.horizontal, 8)
        .background(Color(.systemGray).opacity(0.3))
        .cornerRadius(12)
    }
    
    private var actionButtonsSection: some View {
        HStack(spacing: 12) {
            // Plan Together Button
            Button {
                // Plan together action
            } label: {
                HStack {
                    Image(systemName: "plus")
                    Text("Plan Together")
                }
                .font(.headline)
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .background(Color.blue)
                .cornerRadius(12)
            }
            
            // Calendar Button
            Button {
                // Calendar view
            } label: {
                Image(systemName: "calendar")
                    .font(.title3)
                    .foregroundColor(.white)
                    .frame(width: 50, height: 50)
                    .background(Color(.systemGray).opacity(0.3))
                    .cornerRadius(12)
            }
        }
    }
    
    private var yourCircleSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Section Header
            HStack {
                Text("Your Circle")
                    .font(.title3)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                
                Spacer()
                
                Text("View All")
                    .font(.subheadline)
                    .foregroundColor(.blue)
            }
            .padding(.horizontal)
            
            // Friends List
            VStack(spacing: 12) {
                if friends.isEmpty {
                    Text("No friends yet")
                        .foregroundColor(.gray)
                        .padding()
                } else {
                    ForEach(friends.prefix(3)) { friend in
                        friendCard(friend: friend)
                    }
                }
            }
            .padding(.horizontal)
        }
    }
    
    private func friendCard(friend: Friend) -> some View {
        HStack(spacing: 12) {
            // Profile Picture with Status
            ZStack(alignment: .bottomLeading) {
                Circle()
                    .fill(Color.blue.opacity(0.2))
                    .frame(width: 50, height: 50)
                    .overlay(
                        Text(friend.name.prefix(1))
                            .font(.headline)
                            .foregroundColor(.blue)
                    )
                
                // Status Dot
                Circle()
                    .fill(statusColor(for: friend.status))
                    .frame(width: 12, height: 12)
                    .overlay(
                        Circle()
                            .stroke(Color(.black), lineWidth: 2)
                    )
                    .offset(x: -2, y: 2)
            }
            
            // Name and Status
            VStack(alignment: .leading, spacing: 4) {
                Text(friend.name)
                    .font(.headline)
                    .foregroundColor(.white)
                
                Text(statusText(for: friend))
                    .font(.subheadline)
                    .foregroundColor(.white.opacity(0.7))
            }
            
            Spacer()
            
            // Calendar Icon
            Button {
                // View calendar
            } label: {
                Image(systemName: "calendar")
                    .font(.title3)
                    .foregroundColor(.blue)
            }
        }
        .padding()
        .background(Color(.systemGray).opacity(0.2))
        .cornerRadius(12)
    }
    
    private var peopleYouMayKnowSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Section Header
            HStack {
                Text("People You May Know")
                    .font(.title3)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                
                Spacer()
                
                Text("See More")
                    .font(.subheadline)
                    .foregroundColor(.blue)
            }
            .padding(.horizontal)
            
            // Horizontal Scrollable Cards
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {
                    ForEach(suggestedConnections.prefix(3)) { suggestion in
                        suggestionCard(suggestion: suggestion)
                    }
                }
                .padding(.horizontal)
            }
        }
    }
    
    private func suggestionCard(suggestion: SuggestedConnection) -> some View {
        VStack(spacing: 12) {
            // Profile Picture
            Circle()
                .fill(Color.blue.opacity(0.2))
                .frame(width: 70, height: 70)
                .overlay(
                    Text(suggestion.name.prefix(1))
                        .font(.title)
                        .fontWeight(.semibold)
                        .foregroundColor(.blue)
                )
            
            VStack(spacing: 4) {
                Text(suggestion.name)
                    .font(.headline)
                    .foregroundColor(.white)
                
                if !suggestion.sharedInterests.isEmpty {
                    Text(suggestion.sharedInterests.joined(separator: ", "))
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.7))
                        .lineLimit(1)
                }
            }
            
            Button {
                // Connect action
            } label: {
                Text("Connect")
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 8)
                    .background(Color.blue)
                    .cornerRadius(8)
            }
        }
        .frame(width: 140)
        .padding()
        .background(Color(.systemGray).opacity(0.2))
        .cornerRadius(12)
    }
    
    private func statusColor(for status: FriendStatus) -> Color {
        switch status {
        case .free: return .green
        case .busy: return .yellow
        case .online: return .blue
        case .offline: return .gray
        }
    }
    
    private func statusText(for friend: Friend) -> String {
        switch friend.status {
        case .free: return "Free until 3pm today"
        case .busy: return "In class until 2pm"
        case .online: return "Available now"
        case .offline: return "Offline"
        }
    }
}

#Preview {
    HomeView()
        .modelContainer(for: [Friend.self, SuggestedConnection.self, Alert.self], inMemory: true)
}






