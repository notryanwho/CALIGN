//
//  SampleData.swift
//
//

import Foundation
import SwiftData

func createSampleData(modelContext: ModelContext) {
    // Clear existing data
    try? modelContext.delete(model: Friend.self)
    try? modelContext.delete(model: SuggestedConnection.self)
    try? modelContext.delete(model: Event.self)
    try? modelContext.delete(model: Alert.self)
    try? modelContext.delete(model: Conversation.self)
    try? modelContext.delete(model: Message.self)
    try? modelContext.delete(model: CalendarEvent.self)
    
    // Create sample friends
    let friend1 = Friend(name: "Sarah Chen", school: "Stanford University")
    friend1.status = .free
    friend1.mutualFriends = 5
    
    let friend2 = Friend(name: "Alex Rodriguez", school: "MIT")
    friend2.status = .busy
    friend2.mutualFriends = 3
    
    let friend3 = Friend(name: "Jordan Taylor", school: "Stanford University")
    friend3.status = .online
    friend3.mutualFriends = 8
    
    let friend4 = Friend(name: "Maya Patel", school: "UC Berkeley")
    friend4.status = .offline
    friend4.mutualFriends = 2
    
    // Create sample suggested connections
    let suggestion1 = SuggestedConnection(
        name: "Chris Lee",
        school: "Stanford University",
        mutualConnections: 7,
        sharedInterests: ["Tech", "Basketball", "Food"]
    )
    
    let suggestion2 = SuggestedConnection(
        name: "Emily Johnson",
        school: "MIT",
        mutualConnections: 4,
        sharedInterests: ["Music", "Dancing"]
    )
    
    let suggestion3 = SuggestedConnection(
        name: "David Kim",
        school: "Stanford University",
        mutualConnections: 6,
        sharedInterests: ["Tech", "Gaming", "Startups"]
    )
    
    modelContext.insert(friend1)
    modelContext.insert(friend2)
    modelContext.insert(friend3)
    modelContext.insert(friend4)
    modelContext.insert(suggestion1)
    modelContext.insert(suggestion2)
    modelContext.insert(suggestion3)
    
    // Create sample events
    let calendar = Calendar.current
    
    let event1 = Event(
        name: "Tech Career Fair",
        eventType: .professional,
        date: calendar.date(byAdding: .day, value: 2, to: Date()) ?? Date(),
        timeSlot: "2:00 PM - 5:00 PM",
        venue: "Student Center",
        host: "Career Services",
        eventDescription: "Join us for our annual tech career fair featuring top tech companies looking to recruit talented students. Network with industry professionals and explore career opportunities.",
        attendeeCount: 150,
        tags: ["Tech", "Career", "Networking"],
        isRecommended: true,
        freeTimeSlot: "Free at 2pm-5pm"
    )
    
    let event2 = Event(
        name: "Friday Night Pizza Party",
        eventType: .food,
        date: calendar.date(byAdding: .day, value: 3, to: Date()) ?? Date(),
        timeSlot: "6:00 PM - 9:00 PM",
        venue: "Main Quad",
        host: "Social Committee",
        eventDescription: "Free pizza, music, and games on the quad! Come hang out with friends and meet new people.",
        attendeeCount: 85,
        tags: ["Food", "Social", "Party"],
        isRecommended: false,
        freeTimeSlot: ""
    )
    
    let event3 = Event(
        name: "JavaScript Workshop",
        eventType: .workshop,
        date: calendar.date(byAdding: .day, value: 5, to: Date()) ?? Date(),
        timeSlot: "3:00 PM - 5:00 PM",
        venue: "CS Building Room 101",
        host: "Computer Science Club",
        eventDescription: "Learn modern JavaScript fundamentals and best practices. All skill levels welcome!",
        attendeeCount: 45,
        tags: ["Tech", "Learning", "JavaScript"],
        isRecommended: true,
        freeTimeSlot: "Free at 3pm-5pm"
    )
    
    let event4 = Event(
        name: "Basketball Tournament",
        eventType: .sports,
        date: calendar.date(byAdding: .day, value: 7, to: Date()) ?? Date(),
        timeSlot: "10:00 AM - 2:00 PM",
        venue: "Rec Center Gym",
        host: "Intramural Sports",
        eventDescription: "3v3 basketball tournament. Sign up with your team or join as a free agent!",
        attendeeCount: 120,
        tags: ["Sports", "Competition", "Fitness"],
        isRecommended: false,
        freeTimeSlot: ""
    )
    
    let event5 = Event(
        name: "Startup Pitch Night",
        eventType: .professional,
        date: calendar.date(byAdding: .day, value: 10, to: Date()) ?? Date(),
        timeSlot: "7:00 PM - 9:30 PM",
        venue: "Business School Auditorium",
        host: "Entrepreneurship Club",
        eventDescription: "Watch student entrepreneurs pitch their startup ideas to a panel of investors.",
        attendeeCount: 95,
        tags: ["Startups", "Business", "Innovation"],
        isRecommended: true,
        freeTimeSlot: "Free at 7pm-9:30pm"
    )
    
    let event6 = Event(
        name: "Study Group: Calculus Exam",
        eventType: .academic,
        date: calendar.date(byAdding: .day, value: 1, to: Date()) ?? Date(),
        timeSlot: "4:00 PM - 6:00 PM",
        venue: "Library Study Room 3",
        host: "Study Buddy Group",
        eventDescription: "Review for the upcoming calculus exam. Bring practice problems and questions.",
        attendeeCount: 12,
        tags: ["Academic", "Study", "Math"],
        isRecommended: false,
        freeTimeSlot: ""
    )
    
    let event7 = Event(
        name: "Campus Food Tour",
        eventType: .food,
        date: calendar.date(byAdding: .day, value: 4, to: Date()) ?? Date(),
        timeSlot: "12:00 PM - 2:00 PM",
        venue: "Various Campus Locations",
        host: "Foodie Club",
        eventDescription: "Explore the best food spots on campus with fellow food lovers.",
        attendeeCount: 30,
        tags: ["Food", "Tour", "Social"],
        isRecommended: true,
        freeTimeSlot: "Free at 12pm-2pm"
    )
    
    let event8 = Event(
        name: "Photography Workshop",
        eventType: .workshop,
        date: calendar.date(byAdding: .day, value: 6, to: Date()) ?? Date(),
        timeSlot: "1:00 PM - 3:00 PM",
        venue: "Arts Building Studio A",
        host: "Photography Society",
        eventDescription: "Learn photography basics and composition techniques. Bring your camera or phone!",
        attendeeCount: 25,
        tags: ["Arts", "Learning", "Photography"],
        isRecommended: false,
        freeTimeSlot: ""
    )
    
    modelContext.insert(event1)
    modelContext.insert(event2)
    modelContext.insert(event3)
    modelContext.insert(event4)
    modelContext.insert(event5)
    modelContext.insert(event6)
    modelContext.insert(event7)
    modelContext.insert(event8)
    
    // Create sample alerts
    let alert1 = Alert(
        type: .event,
        title: "Event Tomorrow",
        message: "Tech Career Fair starts tomorrow at 2:00 PM. Don't forget to attend!",
        timestamp: Date().addingTimeInterval(-3600),
        status: .unread
    )
    
    let alert2 = Alert(
        type: .friendRequest,
        title: "Friend Request",
        message: "Sarah Chen wants to add you as a friend",
        timestamp: Date().addingTimeInterval(-7200),
        status: .unread,
        actionButtonText: "Accept"
    )
    
    let alert3 = Alert(
        type: .message,
        title: "New Message",
        message: "Alex Rodriguez sent you a message",
        timestamp: Date().addingTimeInterval(-10800),
        status: .unread
    )
    
    let alert4 = Alert(
        type: .reminder,
        title: "Calendar Reminder",
        message: "You have free time at 3 PM. Consider attending the JavaScript Workshop",
        timestamp: Date().addingTimeInterval(-14400),
        status: .unread
    )
    
    let alert5 = Alert(
        type: .eventInvite,
        title: "Event Invitation",
        message: "Jordan Taylor invited you to the Friday Night Pizza Party",
        timestamp: Date().addingTimeInterval(-18000),
        status: .read,
        actionButtonText: "RSVP"
    )
    
    let alert6 = Alert(
        type: .friendActivity,
        title: "Friend Activity",
        message: "Maya Patel added a new event to their calendar",
        timestamp: Date().addingTimeInterval(-21600),
        status: .read
    )
    
    modelContext.insert(alert1)
    modelContext.insert(alert2)
    modelContext.insert(alert3)
    modelContext.insert(alert4)
    modelContext.insert(alert5)
    modelContext.insert(alert6)
    
    // Create sample conversations and messages
    let conversation1 = Conversation(
        name: "Sarah Chen",
        participants: ["You", "Sarah Chen"],
        lastMessage: "Hey! Are you going to the Tech Career Fair?",
        lastMessageTime: Date().addingTimeInterval(-3600),
        unreadCount: 1,
        isGroupChat: false
    )
    
    let conversation2 = Conversation(
        name: "Alex Rodriguez",
        participants: ["You", "Alex Rodriguez"],
        lastMessage: "Thanks for the invite!",
        lastMessageTime: Date().addingTimeInterval(-86400),
        unreadCount: 0,
        isGroupChat: false
    )
    
    let conversation3 = Conversation(
        name: "Study Group",
        participants: ["You", "Sarah", "Alex", "Jordan"],
        lastMessage: "Meeting at 3pm today",
        lastMessageTime: Date().addingTimeInterval(-7200),
        unreadCount: 2,
        isGroupChat: true
    )
    
    modelContext.insert(conversation1)
    modelContext.insert(conversation2)
    modelContext.insert(conversation3)
    
    // Create sample messages
    let message1 = Message(
        conversationId: conversation1.id,
        senderName: "You",
        messageText: "Yeah, I'll be there! Want to meet up before?",
        timestamp: Date().addingTimeInterval(-1800),
        isRead: true
    )
    
    let message2 = Message(
        conversationId: conversation1.id,
        senderName: "Sarah Chen",
        messageText: "Sounds good! I'll see you there.",
        timestamp: Date().addingTimeInterval(-1200),
        isRead: false
    )
    
    let message3 = Message(
        conversationId: conversation2.id,
        senderName: "Alex Rodriguez",
        messageText: "Are you free this weekend?",
        timestamp: Date().addingTimeInterval(-172800),
        isRead: true
    )
    
    let message4 = Message(
        conversationId: conversation3.id,
        senderName: "Jordan Taylor",
        messageText: "Can't make it today, sorry!",
        timestamp: Date().addingTimeInterval(-14400),
        isRead: false
    )
    
    modelContext.insert(message1)
    modelContext.insert(message2)
    modelContext.insert(message3)
    modelContext.insert(message4)
    
    // Create sample calendar events
    let cal = Calendar.current
    let today = Date()
    
    let class1 = CalendarEvent(
        title: "Calculus 101",
        date: cal.date(byAdding: .day, value: 1, to: today) ?? today,
        timeSlot: "9:00 AM - 10:30 AM",
        type: "class",
        color: "blue",
        location: "Building A, Room 101"
    )
    
    let class2 = CalendarEvent(
        title: "Computer Science",
        date: cal.date(byAdding: .day, value: 1, to: today) ?? today,
        timeSlot: "11:00 AM - 12:30 PM",
        type: "class",
        color: "blue",
        location: "CS Building, Room 205"
    )
    
    let calEvent1 = CalendarEvent(
        title: "Tech Career Fair",
        date: cal.date(byAdding: .day, value: 2, to: today) ?? today,
        timeSlot: "2:00 PM - 5:00 PM",
        type: "event",
        color: "orange",
        location: "Student Center"
    )
    
    let study1 = CalendarEvent(
        title: "Study Group",
        date: today,
        timeSlot: "4:00 PM - 6:00 PM",
        type: "study",
        color: "purple",
        location: "Library"
    )
    
    modelContext.insert(class1)
    modelContext.insert(class2)
    modelContext.insert(calEvent1)
    modelContext.insert(study1)
}

