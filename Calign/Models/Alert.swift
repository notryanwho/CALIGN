//
//  Alert.swift
//  Calign
//
//  Created by Ryan Wu on 10/21/25.
//

import Foundation
import SwiftData

enum AlertType: String, Codable, CaseIterable {
    case event = "Event"
    case friendRequest = "Friend Request"
    case message = "Message"
    case reminder = "Reminder"
    case friendActivity = "Friend Activity"
    case eventInvite = "Event Invite"
    
    var icon: String {
        switch self {
        case .event: return "calendar"
        case .friendRequest: return "person.badge.plus"
        case .message: return "message"
        case .reminder: return "bell"
        case .friendActivity: return "person.2"
        case .eventInvite: return "calendar.badge.exclamationmark"
        }
    }
    
    var color: String {
        switch self {
        case .event: return "blue"
        case .friendRequest: return "green"
        case .message: return "purple"
        case .reminder: return "orange"
        case .friendActivity: return "cyan"
        case .eventInvite: return "pink"
        }
    }
}

enum AlertStatus: String, Codable {
    case unread
    case read
    case dismissed
}

@Model
final class Alert {
    var id: UUID
    var typeRaw: String // Store as String for SwiftData
    var title: String
    var message: String
    var timestamp: Date
    var statusRaw: String // Store as String for SwiftData
    var relatedEventId: UUID?
    var relatedFriendId: UUID?
    var actionButtonText: String?
    var actionURL: String?
    
    // Computed properties
    var type: AlertType {
        get { AlertType(rawValue: typeRaw) ?? .event }
        set { typeRaw = newValue.rawValue }
    }
    
    var status: AlertStatus {
        get { AlertStatus(rawValue: statusRaw) ?? .unread }
        set { statusRaw = newValue.rawValue }
    }
    
    init(
        type: AlertType,
        title: String,
        message: String,
        timestamp: Date = Date(),
        status: AlertStatus = .unread,
        relatedEventId: UUID? = nil,
        relatedFriendId: UUID? = nil,
        actionButtonText: String? = nil,
        actionURL: String? = nil
    ) {
        self.id = UUID()
        self.typeRaw = type.rawValue
        self.title = title
        self.message = message
        self.timestamp = timestamp
        self.statusRaw = status.rawValue
        self.relatedEventId = relatedEventId
        self.relatedFriendId = relatedFriendId
        self.actionButtonText = actionButtonText
        self.actionURL = actionURL
    }
}






