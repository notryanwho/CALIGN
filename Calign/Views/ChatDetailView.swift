//
//  ChatDetailView.swift
//
//

import SwiftUI
import SwiftData

struct ChatDetailView: View {
    let conversation: Conversation
    @Environment(\.dismiss) private var dismiss
    @Query private var messages: [Message]
    @FocusState private var isInputFocused: Bool
    
    @State private var messageText = ""
    @State private var showingShareCalendar = false
    @State private var showingEventInvite = false
    
    private var conversationMessages: [Message] {
        messages.filter { $0.conversationId == conversation.id }
            .sorted { $0.timestamp < $1.timestamp }
    }
    
    var body: some View {
        VStack(spacing: 0) {
            // Messages List
            ScrollViewReader { proxy in
                ScrollView {
                    LazyVStack(spacing: 12) {
                        ForEach(conversationMessages) { message in
                            MessageBubble(message: message)
                                .id(message.id)
                        }
                    }
                    .padding()
                }
                .onAppear {
                    if let lastMessage = conversationMessages.last {
                        withAnimation {
                            proxy.scrollTo(lastMessage.id, anchor: .bottom)
                        }
                    }
                }
                .onChange(of: conversationMessages.count) {
                    if let lastMessage = conversationMessages.last {
                        withAnimation {
                            proxy.scrollTo(lastMessage.id, anchor: .bottom)
                        }
                    }
                }
            }
            
            Divider()
            
            // Input Bar
            inputBar
        }
        .navigationTitle(conversation.name)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Menu {
                    Button {
                        showingShareCalendar = true
                    } label: {
                        Label("Share Calendar", systemImage: "calendar")
                    }
                    
                    Button {
                        showingEventInvite = true
                    } label: {
                        Label("Invite to Event", systemImage: "calendar.badge.exclamationmark")
                    }
                    
                    if conversation.isGroupChat {
                        Button {
                            // TODO: Show group info
                        } label: {
                            Label("Group Info", systemImage: "info.circle")
                        }
                    }
                } label: {
                    Image(systemName: "ellipsis.circle")
                }
            }
        }
        .sheet(isPresented: $showingShareCalendar) {
            ShareCalendarView()
        }
        .sheet(isPresented: $showingEventInvite) {
            EventInviteView()
        }
    }
    
    private var inputBar: some View {
        HStack(spacing: 12) {
            // Message Input
            HStack {
                TextField("Type a message...", text: $messageText, axis: .vertical)
                    .textFieldStyle(.roundedBorder)
                    .lineLimit(1...4)
                    .focused($isInputFocused)
                
                // Send Button
                Button {
                    sendMessage()
                } label: {
                    Image(systemName: "arrow.up.circle.fill")
                        .font(.title2)
                        .foregroundColor(messageText.isEmpty ? .gray : .blue)
                }
                .disabled(messageText.isEmpty)
            }
            .padding(.horizontal)
        }
        .padding(.vertical, 8)
        .background(Color(.systemBackground))
    }
    
    private func sendMessage() {
        guard !messageText.isEmpty else { return }
        
        let _ = Message(
            conversationId: conversation.id,
            senderName: "You",
            messageText: messageText,
            isRead: true
        )
        
        // Update conversation
        conversation.lastMessage = messageText
        conversation.lastMessageTime = Date()
        
        messageText = ""
        isInputFocused = false
    }
}

struct MessageBubble: View {
    let message: Message
    let isFromCurrentUser: Bool = true // For demo purposes
    
    var body: some View {
        HStack {
            if isFromCurrentUser {
                Spacer()
            }
            
            VStack(alignment: isFromCurrentUser ? .trailing : .leading, spacing: 4) {
                if !isFromCurrentUser {
                    Text(message.senderName)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                
                Text(message.messageText)
                    .font(.body)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                    .background(isFromCurrentUser ? Color.blue : Color(.systemGray5))
                    .foregroundColor(isFromCurrentUser ? .white : .primary)
                    .cornerRadius(16)
                
                Text(message.timestamp, style: .time)
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }
            .frame(maxWidth: 250, alignment: isFromCurrentUser ? .trailing : .leading)
            
            if !isFromCurrentUser {
                Spacer()
            }
        }
    }
}

#Preview {
    NavigationStack {
        ChatDetailView(conversation: Conversation(
            name: "Sarah Chen",
            participants: ["You", "Sarah Chen"]
        ))
    }
    .modelContainer(for: [Conversation.self, Message.self], inMemory: true)
}

