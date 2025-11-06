//
//  MessagesListView.swift
//
//

import SwiftUI
import SwiftData

struct MessagesListView: View {
    @Query(sort: \Conversation.lastMessageTime, order: .reverse) private var conversations: [Conversation]
    @Environment(\.modelContext) private var modelContext
    @State private var showingNewChat = false
    
    var body: some View {
        NavigationStack {
            if conversations.isEmpty {
                emptyStateView
            } else {
                List {
                    ForEach(conversations) { conversation in
                        NavigationLink {
                            ChatDetailView(conversation: conversation)
                        } label: {
                            ConversationRow(conversation: conversation)
                        }
                    }
                    .onDelete(perform: deleteConversations)
                }
            }
        }
        .navigationTitle("Messages")
        .navigationBarTitleDisplayMode(.large)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    showingNewChat = true
                } label: {
                    Image(systemName: "square.and.pencil")
                        .font(.title3)
                }
            }
        }
        .sheet(isPresented: $showingNewChat) {
            NewChatView()
        }
    }
    
    private var emptyStateView: some View {
        VStack(spacing: 20) {
            Image(systemName: "message.fill")
                .font(.system(size: 60))
                .foregroundColor(.gray.opacity(0.5))
            
            Text("No Messages Yet")
                .font(.title2)
                .fontWeight(.semibold)
            
            Text("Start a conversation with your friends!")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
            
            Button {
                showingNewChat = true
            } label: {
                HStack {
                    Image(systemName: "plus.circle.fill")
                    Text("New Message")
                }
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(12)
            }
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    
    private func deleteConversations(at offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(conversations[index])
        }
    }
}

struct ConversationRow: View {
    let conversation: Conversation
    
    var body: some View {
        HStack(spacing: 12) {
            // Avatar
            Circle()
                .fill(LinearGradient(
                    colors: conversation.isGroupChat ? [.blue, .purple] : [.green, .blue],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                ))
                .frame(width: 50, height: 50)
                .overlay(
                    Text(conversation.name.prefix(1).uppercased())
                        .font(.title3)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                )
            
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(conversation.name)
                        .font(.headline)
                        .foregroundColor(conversation.unreadCount > 0 ? .primary : .secondary)
                    
                    Spacer()
                    
                    if conversation.unreadCount > 0 {
                        Text(conversation.lastMessageTime.formatted(date: .omitted, time: .shortened))
                            .font(.caption)
                            .foregroundColor(.blue)
                    } else {
                        Text(conversation.lastMessageTime.formatted(date: .omitted, time: .shortened))
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                
                HStack {
                    if !conversation.lastMessage.isEmpty {
                        Text(conversation.lastMessage)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .lineLimit(1)
                    } else {
                        Text("No messages")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                            .italic()
                    }
                    
                    Spacer()
                    
                    if conversation.unreadCount > 0 {
                        Circle()
                            .fill(Color.blue)
                            .frame(width: 20, height: 20)
                            .overlay(
                                Text("\(conversation.unreadCount)")
                                    .font(.caption2)
                                    .fontWeight(.bold)
                                    .foregroundColor(.white)
                            )
                    }
                }
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    MessagesListView()
        .modelContainer(for: [Conversation.self, Message.self], inMemory: true)
}






