//
//  EventCardView.swift
//
//

import SwiftUI

struct EventCardView: View {
    let event: Event
    @State private var showingDetails = false
    @State private var currentRSVP: RSVPStatus
    
    init(event: Event) {
        self.event = event
        _currentRSVP = State(initialValue: event.rsvpStatus)
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Header with type and date
            HStack(alignment: .top) {
                // Event Type Badge
                EventTypeBadge(eventType: event.eventType)
                
                Spacer()
                
                // Recommended Tag
                if event.isRecommended {
                    RecommendedTag()
                }
            }
            
            // Event Name
            Text(event.name)
                .font(.title3)
                .fontWeight(.semibold)
                .foregroundColor(.primary)
                .multilineTextAlignment(.leading)
            
            // Time and Venue
            HStack(spacing: 12) {
                Label(event.timeSlot, systemImage: "clock.fill")
                Label(event.venue, systemImage: "mappin.circle.fill")
            }
            .font(.subheadline)
            .foregroundColor(.secondary)
            
            // Date
            Text(event.date, format: .dateTime.month().day().year())
                .font(.caption)
                .foregroundColor(.secondary)
                .padding(.leading, 4)
            
            // Description
            Text(event.eventDescription)
                .font(.footnote)
                .foregroundColor(.secondary)
                .lineLimit(2)
            
            // Attendees
            if event.attendeeCount > 0 {
                HStack(spacing: 4) {
                    Image(systemName: "person.2.fill")
                    Text("\(event.attendeeCount) attending")
                }
                .font(.caption)
                .foregroundColor(.blue)
            }
            
            // Free Time Slot Indicator
            if !event.freeTimeSlot.isEmpty {
                HStack(spacing: 6) {
                    Image(systemName: "clock.badge.checkmark.fill")
                        .foregroundColor(.green)
                    Text("You're free during this time")
                        .font(.caption)
                        .foregroundColor(.green)
                }
                .padding(.vertical, 4)
                .padding(.horizontal, 8)
                .background(Color.green.opacity(0.1))
                .cornerRadius(8)
            }
            
            Divider()
            
            // RSVP Buttons
            rsvpButtons
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.05), radius: 10, x: 0, y: 2)
        .sheet(isPresented: $showingDetails) {
            EventDetailView(event: event)
        }
    }
    
    private var rsvpButtons: some View {
        HStack(spacing: 12) {
            // Interested Button
            Button {
                currentRSVP = (currentRSVP == .interested) ? .none : .interested
            } label: {
                HStack {
                    Image(systemName: currentRSVP == .interested ? "star.fill" : "star")
                    Text("Interested")
                }
                .font(.subheadline)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 10)
                .background(currentRSVP == .interested ? Color.orange.opacity(0.2) : Color(.systemGray6))
                .foregroundColor(currentRSVP == .interested ? .orange : .primary)
                .cornerRadius(10)
            }
            
            // Going Button
            Button {
                currentRSVP = (currentRSVP == .going) ? .none : .going
            } label: {
                HStack {
                    Image(systemName: currentRSVP == .going ? "checkmark.circle.fill" : "plus.circle")
                    Text("Going")
                }
                .font(.subheadline)
                .fontWeight(.semibold)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 10)
                .background(currentRSVP == .going ? Color.green.opacity(0.2) : Color(.systemGray6))
                .foregroundColor(currentRSVP == .going ? .green : .primary)
                .cornerRadius(10)
            }
            
            // Details Button
            Button {
                showingDetails = true
            } label: {
                Image(systemName: "info.circle")
                    .font(.title3)
                    .foregroundColor(.blue)
            }
        }
    }
}

// Event Type Badge
struct EventTypeBadge: View {
    let eventType: EventType
    
    var body: some View {
        HStack(spacing: 6) {
            Image(systemName: eventType.icon)
                .font(.caption)
            Text(eventType.rawValue)
                .font(.caption)
                .fontWeight(.medium)
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 6)
        .background(Color(eventType.color).opacity(0.2))
        .foregroundColor(Color(eventType.color))
        .cornerRadius(8)
    }
}

// Recommended Tag
struct RecommendedTag: View {
    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: "sparkles")
            Text("Recommended")
                .font(.caption)
                .fontWeight(.medium)
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 4)
        .background(Color.blue.opacity(0.15))
        .foregroundColor(.blue)
        .cornerRadius(6)
    }
}

#Preview {
    ScrollView {
        VStack {
            EventCardView(event: Event(
                name: "Tech Career Fair",
                eventType: .professional,
                date: Date(),
                timeSlot: "2:00 PM - 5:00 PM",
                venue: "Student Center",
                host: "Career Services",
                eventDescription: "Join us for our annual tech career fair featuring top tech companies.",
                attendeeCount: 150,
                tags: ["Tech", "Career"],
                isRecommended: true,
                freeTimeSlot: "Free at 2pm-5pm"
            ))
        }
        .padding()
    }
}

