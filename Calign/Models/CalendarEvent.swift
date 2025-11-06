//
//  CalendarEvent.swift
//
//

import Foundation
import SwiftData

@Model
final class CalendarEvent {
    var id: UUID
    var title: String
    var date: Date
    var timeSlot: String
    var type: String // "class", "event", "study", "free"
    var color: String
    var location: String?
    var notes: String?
    
    init(
        title: String,
        date: Date,
        timeSlot: String,
        type: String = "event",
        color: String = "blue",
        location: String? = nil,
        notes: String? = nil
    ) {
        self.id = UUID()
        self.title = title
        self.date = date
        self.timeSlot = timeSlot
        self.type = type
        self.color = color
        self.location = location
        self.notes = notes
    }
}






