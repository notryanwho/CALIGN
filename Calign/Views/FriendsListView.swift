//
//  FriendsListView.swift
//  Calign
//
//  Created by Ryan Wu on 10/21/25.
//

import SwiftUI
import SwiftData

struct FriendsListView: View {
    @Query private var friends: [Friend]
    @Query private var suggestedConnections: [SuggestedConnection]
    
    @State private var showingAddFriend = false
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    // My Friends Section
                    friendsSection
                    
                    Divider()
                        .padding(.horizontal)
                    
                    // Suggested Connections Section
                    suggestedConnectionsSection
                }
                .padding(.top)
            }
            .navigationTitle("My Friends")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showingAddFriend = true
                    } label: {
                        Image(systemName: "person.badge.plus")
                            .font(.title3)
                    }
                }
            }
            .sheet(isPresented: $showingAddFriend) {
                AddFriendView()
            }
        }
    }
    
    private var friendsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("My Friends")
                .font(.headline)
                .padding(.horizontal)
            
            if friends.isEmpty {
                emptyFriendsView
            } else {
                ForEach(friends) { friend in
                    FriendRowView(friend: friend)
                        .padding(.horizontal)
                }
            }
        }
    }
    
    private var emptyFriendsView: some View {
        VStack(spacing: 12) {
            Image(systemName: "person.2.slash")
                .font(.system(size: 50))
                .foregroundColor(.gray.opacity(0.5))
            Text("No friends yet")
                .font(.subheadline)
                .foregroundColor(.secondary)
            Button("Add Friends") {
                showingAddFriend = true
            }
            .buttonStyle(.bordered)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 30)
    }
    
    private var suggestedConnectionsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Suggested Connections")
                .font(.headline)
                .padding(.horizontal)
            
            if suggestedConnections.isEmpty {
                VStack(spacing: 8) {
                    Image(systemName: "person.crop.circle.badge.plus")
                        .font(.system(size: 40))
                        .foregroundColor(.gray.opacity(0.5))
                    Text("No suggestions yet")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 20)
            } else {
                ForEach(suggestedConnections) { suggestion in
                    SuggestedConnectionRowView(suggestion: suggestion)
                        .padding(.horizontal)
                }
            }
        }
    }
}

#Preview {
    FriendsListView()
        .modelContainer(for: [Friend.self, SuggestedConnection.self], inMemory: true)
}


