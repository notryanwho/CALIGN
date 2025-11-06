//
//  CalignApp.swift
//  Calign
//
//  Created by Ryan Wu on 10/21/25.
//

import SwiftUI
import SwiftData

@main
struct CalignApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Item.self,
            Friend.self,
            SuggestedConnection.self,
            Event.self,
            UserProfile.self,
            Alert.self,
            Conversation.self,
            Message.self,
            CalendarEvent.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            let container = try ModelContainer(for: schema, configurations: [modelConfiguration])
            
            // Check if user profile exists
            let profileDescriptor = FetchDescriptor<UserProfile>()
            let existingProfile = try container.mainContext.fetch(profileDescriptor).first
            
            if existingProfile == nil {
                // Create default profile
                let defaultProfile = UserProfile(
                    name: "User",
                    email: "user@university.edu",
                    school: "Stanford University",
                    year: "Sophomore",
                    major: "Computer Science",
                    bio: "Welcome to Calign!",
                    interests: ["Technology", "Sports"],
                    clubs: ["Computer Science Club"]
                )
                container.mainContext.insert(defaultProfile)
            }
            
            // Check if we need to add sample data
            let descriptor = FetchDescriptor<Friend>()
            let existingFriends = try container.mainContext.fetch(descriptor)
            
            let alertDescriptor = FetchDescriptor<Alert>()
            let existingAlerts = try container.mainContext.fetch(alertDescriptor)
            
            let conversationDescriptor = FetchDescriptor<Conversation>()
            let existingConversations = try container.mainContext.fetch(conversationDescriptor)
            
            if existingFriends.isEmpty || existingAlerts.isEmpty || existingConversations.isEmpty {
                createSampleData(modelContext: container.mainContext)
            }
            
            return container
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .onOpenURL { url in
                    // Handle Google OAuth callback
                    GoogleCalendarManager.shared.handleCallback(url: url)
                }
        }
        .modelContainer(sharedModelContainer)
    }
}
