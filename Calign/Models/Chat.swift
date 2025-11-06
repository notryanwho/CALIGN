//
//  Chat.swift
//  Calign
//
//  Created by Ryan Wu on 10/21/25.
//

import Foundation
import SwiftData

@Model
final class Conversation {
    var id: UUID
    var participantsRaw: String // Store as comma-separated string
    var name: String // Group name or friend's name
    var lastMessage: String
    var lastMessageTime: Date
    var unreadCount: Int
    var isGroupChat: Bool
    var createdDate: Date
    
    // Computed properties
    var participants: [String] {
        get { participantsRaw.isEmpty ? [] : participantsRaw.components(separatedBy: ",") }
        set { participantsRaw = newValue.joined(separator: ",") }
    }
    
    init(
        id: UUID = UUID(),
        name: String,
        participants: [String],
        lastMessage: String = "",
        lastMessageTime: Date = Date(),
        unreadCount: Int = 0,
        isGroupChat: Bool = false
    ) {
        self.id = id
        self.name = name
        self.participantsRaw = participants.joined(separator: ",")
        self.lastMessage = lastMessage
        self.lastMessageTime = lastMessageTime
        self.unreadCount = unreadCount
        self.isGroupChat = isGroupChat
        self.createdDate = Date()
    }
}

@Model
final class Message {
    var id: UUID
    var conversationId: UUID
    var senderName: String
    var messageText: String
    var timestamp: Date
    var isRead: Bool
    var messageType: String // "text", "invite", "calendar_share"
    var relatedEventId: UUID?
    var relatedUserId: UUID?
    
    init(
        conversationId: UUID,
        senderName: String,
        messageText: String,
        timestamp: Date = Date(),
        isRead: Bool = false,
        messageType: String = "text",
        relatedEventId: UUID? = nil,
        relatedUserId: UUID? = nil
    ) {
        self.id = UUID()
        self.conversationId = conversationId
        self.senderName = senderName
        self.messageText = messageText
        self.timestamp = timestamp
        self.isRead = isRead
        self.messageType = messageType
        self.relatedEventId = relatedEventId
        self.relatedUserId = relatedUserId
    }
}






