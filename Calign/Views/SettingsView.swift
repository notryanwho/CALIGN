//
//  SettingsView.swift
//
//

import SwiftUI

struct SettingsView: View {
    @State private var notificationsEnabled = true
    @State private var shareCalendar = true
    @State private var showOnboarding = false
    
    var body: some View {
        List {
            Section("Account") {
                HStack {
                    Text("Email")
                    Spacer()
                    Text("user@university.edu")
                        .foregroundColor(.secondary)
                }
                
                NavigationLink {
                    GoogleCalendarAuthView()
                } label: {
                    HStack {
                        Image(systemName: "calendar.badge.plus")
                        Text("Google Calendar")
                    }
                }
                
                NavigationLink {
                    Text("Change Password")
                } label: {
                    Text("Change Password")
                }
            }
            
            Section("Privacy") {
                Toggle("Share Calendar", isOn: $shareCalendar)
                Toggle("Show in Friends List", isOn: $shareCalendar)
            }
            
            Section("Notifications") {
                Toggle("Event Reminders", isOn: $notificationsEnabled)
                Toggle("Friend Requests", isOn: $notificationsEnabled)
                Toggle("Messages", isOn: $notificationsEnabled)
            }
            
            Section("Help") {
                Button {
                    showOnboarding = true
                } label: {
                    HStack {
                        Image(systemName: "questionmark.circle")
                        Text("Show Tutorial")
                    }
                }
                
                NavigationLink {
                    Text("Help & Support")
                } label: {
                    HStack {
                        Image(systemName: "envelope")
                        Text("Contact Support")
                    }
                }
            }
            
            Section {
                Button(role: .destructive) {
                    // TODO: Implement logout
                } label: {
                    Text("Log Out")
                        .frame(maxWidth: .infinity)
                }
            }
        }
        .navigationTitle("Settings")
        .sheet(isPresented: $showOnboarding) {
            OnboardingView()
        }
    }
}

#Preview {
    NavigationStack {
        SettingsView()
    }
}


