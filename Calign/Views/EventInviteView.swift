//
//  EventInviteView.swift
//
//

import SwiftUI
import SwiftData

struct EventInviteView: View {
    @Environment(\.dismiss) private var dismiss
    @Query private var events: [Event]
    @State private var selectedEvent: Event?
    
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 20) {
                Text("Invite friends to an event")
                    .font(.title2)
                    .fontWeight(.bold)
                    .padding()
                
                if selectedEvent == nil {
                    Text("Select an event to invite friends")
                        .font(.headline)
                        .padding()
                    
                    List(events.prefix(3)) { event in
                        Button {
                            selectedEvent = event
                        } label: {
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(event.name)
                                        .font(.headline)
                                    Text(event.date.formatted(date: .abbreviated, time: .shortened))
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .foregroundColor(.gray)
                            }
                        }
                    }
                } else {
                    VStack(spacing: 16) {
                        Text("Event:")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                        Text(selectedEvent!.name)
                            .font(.title3)
                            .fontWeight(.semibold)
                        
                        Text("Friend selection coming soon")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                    .padding()
                }
                
                Spacer()
                
                Button {
                    sendInvite()
                    dismiss()
                } label: {
                    Text("Send Invite")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }
                .padding()
                .disabled(selectedEvent == nil)
            }
            .navigationTitle("Invite to Event")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
        }
    }
    
    private func sendInvite() {
        guard let event = selectedEvent else { return }
        // TODO: Implement event invite functionality
        print("Sending invite to event: \(event.name)")
    }
}

#Preview {
    EventInviteView()
        .modelContainer(for: [Event.self], inMemory: true)
}






