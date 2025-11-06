//
//  Event.swift
//  Calign
//
//  Created by Ryan Wu on 10/21/25.
//

import Foundation
import SwiftData

enum EventType: String, Codable, CaseIterable {
    case professional = "Professional"
    case food = "Food"
    case social = "Social"
    case sports = "Sports"
    case academic = "Academic"
    case workshop = "Workshop"
    case party = "Party"
    case club = "Club"
    
    var icon: String {
        switch self {
        case .professional: return "briefcase.fill"
        case .food: return "fork.knife"
        case .social: return "person.2.fill"
        case .sports: return "figure.run"
        case .academic: return "book.fill"
        case .workshop: return "wrench.and.screwdriver.fill"
        case .party: return "party.popper.fill"
        case .club: return "person.3.fill"
        }
    }
    
    var color: String {
        switch self {
        case .professional: return "blue"
        case .food: return "orange"
        case .social: return "green"
        case .sports: return "red"
        case .academic: return "purple"
        case .workshop: return "cyan"
        case .party: return "pink"
        case .club: return "indigo"
        }
    }
}

enum RSVPStatus: String, Codable {
    case none
    case interested
    case going
    case cantGo
}

@Model
final class Event {
    var id: UUID
    var name: String
    var eventTypeRaw: String // Store as String for SwiftData compatibility
    var date: Date
    var timeSlot: String // e.g., "9:00 AM - 11:00 AM"
    var venue: String
    var host: String
    var eventDescription: String
    var attendeeCount: Int
    var tagsRaw: String // Store as comma-separated string
    var isRecommended: Bool
    var rsvpStatusRaw: String
    var freeTimeSlot: String // When user is free for this event
    
    // Computed properties (not stored)
    var eventType: EventType {
        get { EventType(rawValue: eventTypeRaw) ?? .social }
        set { eventTypeRaw = newValue.rawValue }
    }
    
    var tags: [String] {
        get { tagsRaw.isEmpty ? [] : tagsRaw.components(separatedBy: ",") }
        set { tagsRaw = newValue.joined(separator: ",") }
    }
    
    var rsvpStatus: RSVPStatus {
        get { RSVPStatus(rawValue: rsvpStatusRaw) ?? .none }
        set { rsvpStatusRaw = newValue.rawValue }
    }
    
    init(
        name: String,
        eventType: EventType,
        date: Date,
        timeSlot: String,
        venue: String,
        host: String,
        eventDescription: String,
        attendeeCount: Int = 0,
        tags: [String] = [],
        isRecommended: Bool = false,
        freeTimeSlot: String = ""
    ) {
        self.id = UUID()
        self.name = name
        self.eventTypeRaw = eventType.rawValue
        self.date = date
        self.timeSlot = timeSlot
        self.venue = venue
        self.host = host
        self.eventDescription = eventDescription
        self.attendeeCount = attendeeCount
        self.tagsRaw = tags.joined(separator: ",")
        self.isRecommended = isRecommended
        self.rsvpStatusRaw = RSVPStatus.none.rawValue
        self.freeTimeSlot = freeTimeSlot
    }
}

