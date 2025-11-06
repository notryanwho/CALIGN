//
//  EventDetailView.swift
//
//

import SwiftUI
import SwiftData

struct EventDetailView: View {
    let event: Event
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    @State private var currentRSVP: RSVPStatus
    
    init(event: Event) {
        self.event = event
        _currentRSVP = State(initialValue: event.rsvpStatus)
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Event Header
                    eventHeader
                    
                    Divider()
                    
                    // Details Section
                    detailsSection
                    
                    // Description
                    descriptionSection
                    
                    // RSVP Section
                    rsvpSection
                    
                    // Action Buttons
                    actionButtonsSection
                }
                .padding()
            }
            .navigationTitle(event.name)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        event.rsvpStatus = currentRSVP
                        dismiss()
                    }
                }
            }
        }
    }
    
    private var eventHeader: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Type and Recommended Badge
            HStack {
                EventTypeBadge(eventType: event.eventType)
                if event.isRecommended {
                    RecommendedTag()
                }
                Spacer()
            }
            
            // Date and Time
            VStack(alignment: .leading, spacing: 8) {
                DetailRow(icon: "calendar", text: event.date.formatted(date: .long, time: .omitted))
                DetailRow(icon: "clock.fill", text: event.timeSlot)
                DetailRow(icon: "mappin.circle.fill", text: event.venue)
                DetailRow(icon: "person.fill", text: "Host: \(event.host)")
            }
            
            if !event.freeTimeSlot.isEmpty {
                HStack {
                    Image(systemName: "clock.badge.checkmark.fill")
                        .foregroundColor(.green)
                    Text("You're free during this time: \(event.freeTimeSlot)")
                        .font(.subheadline)
                        .foregroundColor(.green)
                }
                .padding()
                .background(Color.green.opacity(0.1))
                .cornerRadius(12)
            }
            
            if event.attendeeCount > 0 {
                HStack {
                    Image(systemName: "person.2.fill")
                    Text("\(event.attendeeCount) people attending")
                        .font(.subheadline)
                }
                .foregroundColor(.blue)
            }
        }
    }
    
    private var detailsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Event Details")
                .font(.headline)
            
            if !event.tags.isEmpty {
                // Tags
                VStack(alignment: .leading, spacing: 8) {
                    Text("Tags")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    FlowLayout(items: event.tags)
                }
            }
        }
    }
    
    private var descriptionSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Description")
                .font(.headline)
            Text(event.eventDescription)
                .font(.body)
                .foregroundColor(.secondary)
        }
    }
    
    private var rsvpSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Your RSVP")
                .font(.headline)
            
            HStack(spacing: 12) {
                RSVPButton(
                    title: "Going",
                    icon: "checkmark.circle",
                    isSelected: currentRSVP == .going,
                    action: {
                        currentRSVP = (currentRSVP == .going) ? .none : .going
                    }
                )
                
                RSVPButton(
                    title: "Interested",
                    icon: "star",
                    isSelected: currentRSVP == .interested,
                    action: {
                        currentRSVP = (currentRSVP == .interested) ? .none : .interested
                    }
                )
                
                RSVPButton(
                    title: "Can't Go",
                    icon: "xmark.circle",
                    isSelected: currentRSVP == .cantGo,
                    action: {
                        currentRSVP = (currentRSVP == .cantGo) ? .none : .cantGo
                    }
                )
            }
            
            if currentRSVP != .none {
                Text(statusMessage)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .padding(.top, 4)
            }
        }
    }
    
    private var actionButtonsSection: some View {
        VStack(spacing: 12) {
            Button {
                addToCalendar()
            } label: {
                HStack {
                    Image(systemName: "calendar.badge.plus")
                    Text("Add to Calendar")
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(12)
            }
            
            HStack(spacing: 12) {
                Button {
                    shareEvent()
                } label: {
                    HStack {
                        Image(systemName: "square.and.arrow.up")
                        Text("Share")
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color(.systemGray6))
                    .foregroundColor(.blue)
                    .cornerRadius(12)
                }
                
                Button {
                    inviteFriends()
                } label: {
                    HStack {
                        Image(systemName: "person.badge.plus")
                        Text("Invite")
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color(.systemGray6))
                    .foregroundColor(.blue)
                    .cornerRadius(12)
                }
            }
        }
    }
    
    private var statusMessage: String {
        switch currentRSVP {
        case .going: return "You're going to this event!"
        case .interested: return "You're interested in this event"
        case .cantGo: return "You won't be attending this event"
        case .none: return ""
        }
    }
    
    private func addToCalendar() {
        // TODO: Implement calendar integration
        print("Adding to calendar: \(event.name)")
    }
    
    private func shareEvent() {
        // TODO: Implement share functionality
        print("Sharing event: \(event.name)")
    }
    
    private func inviteFriends() {
        // TODO: Implement invite friends
        print("Inviting friends to: \(event.name)")
    }
}

struct RSVPButton: View {
    let title: String
    let icon: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 6) {
                Image(systemName: icon)
                    .font(.title3)
                Text(title)
                    .font(.caption)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 12)
            .background(isSelected ? Color.blue.opacity(0.2) : Color(.systemGray6))
            .foregroundColor(isSelected ? .blue : .secondary)
            .cornerRadius(12)
        }
    }
}

struct DetailRow: View {
    let icon: String
    let text: String
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(.blue)
                .frame(width: 20)
            Text(text)
                .font(.subheadline)
        }
    }
}

// Tag Flow Layout
struct FlowLayout: View {
    let items: [String]
    
    var body: some View {
        ViewThatFits(in: .horizontal) {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(items, id: \.self) { tag in
                        Text(tag)
                            .font(.caption)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(Color.blue.opacity(0.1))
                            .foregroundColor(.blue)
                            .cornerRadius(8)
                    }
                }
            }
        }
    }
}

#Preview {
    EventDetailView(event: Event(
        name: "Tech Career Fair",
        eventType: .professional,
        date: Date(),
        timeSlot: "2:00 PM - 5:00 PM",
        venue: "Student Center",
        host: "Career Services",
        eventDescription: "Join us for our annual tech career fair featuring top tech companies looking to recruit talented students.",
        attendeeCount: 150,
        tags: ["Tech", "Career", "Networking"],
        isRecommended: true,
        freeTimeSlot: "Free at 2pm-5pm"
    ))
}

