//
//  GoogleCalendarAuthView.swift
//  Calign
//
//  Google Calendar Authentication View
//

import SwiftUI
import SwiftData
import AuthenticationServices

struct GoogleCalendarAuthView: View {
    @StateObject private var calendarManager = GoogleCalendarManager.shared
    @Environment(\.modelContext) private var modelContext
    
    @State private var isSyncing = false
    @State private var lastSyncDate: Date?
    @State private var syncedEventsCount = 0
    
    var body: some View {
        VStack(spacing: 24) {
            // Header
            VStack(spacing: 8) {
                Image(systemName: "calendar.badge.plus")
                    .font(.system(size: 60))
                    .foregroundColor(.blue)
                
                Text("Google Calendar")
                    .font(.title2)
                    .fontWeight(.bold)
                
                Text("Connect your Google account to sync events")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
            }
            .padding()
            
            if calendarManager.isAuthenticated {
                // Authenticated State
                VStack(spacing: 16) {
                    HStack {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundColor(.green)
                        Text("Connected")
                            .font(.headline)
                        Spacer()
                    }
                    .padding()
                    .background(Color.green.opacity(0.1))
                    .cornerRadius(12)
                    
                    // Sync Info
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Text("Last Sync:")
                            Spacer()
                            if let lastSync = lastSyncDate {
                                Text(lastSync.formatted(date: .omitted, time: .shortened))
                            } else {
                                Text("Never")
                                    .foregroundColor(.secondary)
                            }
                        }
                        
                        HStack {
                            Text("Synced Events:")
                            Spacer()
                            Text("\(syncedEventsCount)")
                                .fontWeight(.semibold)
                        }
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                    
                    // Sync Button
                    Button {
                        syncEvents()
                    } label: {
                        HStack {
                            if isSyncing {
                                ProgressView()
                                    .progressViewStyle(CircularProgressViewStyle(tint: .white))
                            } else {
                                Image(systemName: "arrow.clockwise")
                            }
                            Text(isSyncing ? "Syncing..." : "Sync Now")
                                .fontWeight(.semibold)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                    }
                    .disabled(isSyncing)
                    
                    // Disconnect Button
                    Button(role: .destructive) {
                        calendarManager.signOut()
                        syncedEventsCount = 0
                        lastSyncDate = nil
                    } label: {
                        Text("Disconnect")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.red.opacity(0.1))
                            .foregroundColor(.red)
                            .cornerRadius(12)
                    }
                }
                .padding()
            } else {
                // Not Authenticated State
                VStack(spacing: 16) {
                    Button {
                        authenticate()
                    } label: {
                        HStack {
                            Image(systemName: "person.badge.plus")
                            Text("Connect Google Account")
                                .fontWeight(.semibold)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                    }
                    
                    Text("We'll sync your calendar events so you can coordinate with friends")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                }
                .padding()
            }
            
            Spacer()
        }
        .navigationTitle("Calendar Sync")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    private func authenticate() {
        calendarManager.signIn()
    }
    
    private func syncEvents() {
        isSyncing = true
        calendarManager.errorMessage = nil
        
        let startDate = Date()
        let endDate = Calendar.current.date(byAdding: .month, value: 3, to: startDate) ?? startDate
        
        calendarManager.syncEvents(startDate: startDate, endDate: endDate) { result in
            isSyncing = false
            
            switch result {
            case .success(let events):
                // Insert events into SwiftData context
                for event in events {
                    modelContext.insert(event)
                }
                do {
                    try modelContext.save()
                    syncedEventsCount = events.count
                    lastSyncDate = Date()
                } catch {
                    calendarManager.errorMessage = "Failed to save events: \(error.localizedDescription)"
                }
            case .failure(let error):
                calendarManager.errorMessage = error.localizedDescription
            }
        }
    }
}

#Preview {
    NavigationStack {
        GoogleCalendarAuthView()
    }
}

