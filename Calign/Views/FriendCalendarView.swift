//
//  FriendCalendarView.swift
//
//

import SwiftUI

struct FriendCalendarView: View {
    let friend: Friend
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Friend Info Header
                    friendHeaderView
                    
                    Divider()
                    
                    // Calendar Content
                    calendarContentView
                }
                .padding()
            }
            .navigationTitle("\(friend.name)'s Calendar")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
    
    private var friendHeaderView: some View {
        HStack(spacing: 16) {
            Circle()
                .fill(Color.blue.opacity(0.2))
                .frame(width: 60, height: 60)
                .overlay(
                    Text(friend.name.prefix(1))
                        .font(.title)
                        .fontWeight(.semibold)
                        .foregroundColor(.blue)
                )
            
            VStack(alignment: .leading, spacing: 4) {
                Text(friend.name)
                    .font(.title2)
                    .fontWeight(.semibold)
                
                if let school = friend.school {
                    Text(school)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
            }
            
            Spacer()
        }
    }
    
    private var calendarContentView: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Today's Schedule
            Text("Today's Schedule")
                .font(.headline)
                .padding(.top)
            
            // Sample calendar events
            calendarEventRow(time: "9:00 AM", title: "Calculus", location: "Building A")
            calendarEventRow(time: "11:00 AM", title: "Chemistry Lab", location: "Building B")
            calendarEventRow(time: "2:00 PM", title: "Free", location: "Available")
            calendarEventRow(time: "4:00 PM", title: "English", location: "Building C")
            
            Text("Request Available Time")
                .font(.headline)
                .padding(.top)
            
            Button {
                // TODO: Implement request functionality
            } label: {
                HStack {
                    Image(systemName: "clock.fill")
                    Text("Request Free Time Slot")
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(12)
            }
        }
    }
    
    private func calendarEventRow(time: String, title: String, location: String) -> some View {
        HStack(spacing: 12) {
            Text(time)
                .font(.caption)
                .foregroundColor(.secondary)
                .frame(width: 60, alignment: .leading)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.body)
                Text(location)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
        }
        .padding(.vertical, 8)
        .padding(.horizontal, 12)
        .background(Color(.systemGray6))
        .cornerRadius(8)
    }
}

#Preview {
    FriendCalendarView(friend: Friend(name: "Sarah Chen", school: "Stanford"))
}


