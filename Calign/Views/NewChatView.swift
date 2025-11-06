//
//  NewChatView.swift
//
//

import SwiftUI
import SwiftData

struct NewChatView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    @Query private var friends: [Friend]
    
    @State private var searchText = ""
    @State private var selectedFriend: Friend?
    @State private var messageText = ""
    
    private var filteredFriends: [Friend] {
        friends.filter { friend in
            searchText.isEmpty || friend.name.localizedCaseInsensitiveContains(searchText)
        }
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Search Bar
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.gray)
                    TextField("Search friends...", text: $searchText)
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(10)
                .padding()
                
                // Friend List
                List(filteredFriends) { friend in
                    Button {
                        selectedFriend = friend
                    } label: {
                        HStack {
                            Circle()
                                .fill(Color.blue.opacity(0.2))
                                .frame(width: 40, height: 40)
                                .overlay(
                                    Text(friend.name.prefix(1))
                                        .font(.headline)
                                        .foregroundColor(.blue)
                                )
                            
                            VStack(alignment: .leading, spacing: 2) {
                                Text(friend.name)
                                    .font(.body)
                                    .foregroundColor(.primary)
                                Text(friend.school ?? "")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                            
                            Spacer()
                            
                            if selectedFriend?.id == friend.id {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundColor(.blue)
                            }
                        }
                    }
                }
                
                // Start Chat Button
                if selectedFriend != nil {
                    VStack {
                        Divider()
                        
                        Button {
                            startChat()
                        } label: {
                            HStack {
                                Image(systemName: "message.fill")
                                Text("Start Chat")
                            }
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("New Message")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
        }
    }
    
    private func startChat() {
        guard let friend = selectedFriend else { return }
        
        let newConversation = Conversation(
            name: friend.name,
            participants: ["You", friend.name],
            isGroupChat: false
        )
        
        modelContext.insert(newConversation)
        dismiss()
    }
}

#Preview {
    NewChatView()
        .modelContainer(for: [Friend.self, Conversation.self], inMemory: true)
}






