//
//  ProfileView.swift
//
//

import SwiftUI
import SwiftData

struct ProfileView: View {
    @Query private var profile: [UserProfile]
    @State private var showingEditProfile = false
    
    private var currentProfile: UserProfile? {
        profile.first
    }
    
    var body: some View {
        if let profile = currentProfile {
            NavigationStack {
                ScrollView {
                    VStack(spacing: 24) {
                        // Profile Header
                        profileHeader(profile: profile)
                        
                        Divider()
                        
                        // Info Sections
                        profileSections(profile: profile)
                    }
                    .padding()
                }
                .navigationTitle("Profile")
                .navigationBarTitleDisplayMode(.large)
                .toolbar {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button {
                            showingEditProfile = true
                        } label: {
                            Image(systemName: "pencil")
                                .font(.title3)
                        }
                    }
                }
                .sheet(isPresented: $showingEditProfile) {
                    EditProfileView(profile: profile)
                }
            }
        } else {
            ProgressView("Loading profile...")
                .onAppear {
                    createDefaultProfile()
                }
        }
    }
    
    private func profileHeader(profile: UserProfile) -> some View {
        VStack(spacing: 16) {
            // Profile Image
            ZStack(alignment: .bottomTrailing) {
                Circle()
                    .fill(LinearGradient(
                        colors: [.blue, .purple],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ))
                    .frame(width: 100, height: 100)
                    .overlay(
                        Text(profile.name.prefix(1))
                            .font(.system(size: 40, weight: .bold))
                            .foregroundColor(.white)
                    )
                
                // Edit icon
                Circle()
                    .fill(Color(.systemBackground))
                    .frame(width: 32, height: 32)
                    .overlay(
                        Image(systemName: "camera.fill")
                            .font(.caption)
                            .foregroundColor(.blue)
                    )
            }
            
            VStack(spacing: 4) {
                Text(profile.name)
                    .font(.title2)
                    .fontWeight(.semibold)
                
                Text(profile.email)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
        }
    }
    
    private func profileSections(profile: UserProfile) -> some View {
        VStack(spacing: 20) {
            // School Information
            InfoSection(title: "School Information", icon: "building.2") {
                InfoRow(label: "School", value: profile.school)
                if !profile.year.isEmpty {
                    InfoRow(label: "Year", value: profile.year)
                }
                if !profile.major.isEmpty {
                    InfoRow(label: "Major", value: profile.major)
                }
            }
            
            // Calendar Connection
            InfoSection(title: "Calendar", icon: "calendar") {
                HStack {
                    Image(systemName: profile.isGoogleCalendarConnected ? "checkmark.circle.fill" : "xmark.circle.fill")
                        .foregroundColor(profile.isGoogleCalendarConnected ? .green : .red)
                    Text(profile.isGoogleCalendarConnected ? "Connected to Google Calendar" : "Not Connected")
                        .font(.subheadline)
                }
                if !profile.isGoogleCalendarConnected {
                    Button("Connect Calendar") {
                        // TODO: Implement calendar connection
                    }
                    .buttonStyle(.bordered)
                    .controlSize(.small)
                    .padding(.top, 4)
                }
            }
            
            // Interests
            if !profile.interests.isEmpty {
                InfoSection(title: "Interests", icon: "heart.fill") {
                    InterestTags(interests: profile.interests)
                }
            }
            
            // Clubs
            if !profile.clubs.isEmpty {
                InfoSection(title: "Clubs", icon: "person.3.fill") {
                    InterestTags(interests: profile.clubs)
                }
            }
            
            // Bio
            if !profile.bio.isEmpty {
                InfoSection(title: "About", icon: "person.text.rectangle") {
                    Text(profile.bio)
                        .font(.body)
                        .foregroundColor(.secondary)
                }
            }
            
            Divider()
            
            // Settings Button
            NavigationLink {
                SettingsView()
            } label: {
                HStack {
                    Image(systemName: "gearshape.fill")
                    Text("Settings")
                    Spacer()
                    Image(systemName: "chevron.right")
                        .foregroundColor(.gray)
                }
                .font(.body)
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)
            }
        }
    }
    
    private func createDefaultProfile() {
        // This will be handled by onboarding
    }
}

struct InfoSection<Content: View>: View {
    let title: String
    let icon: String
    let content: Content
    
    init(title: String, icon: String, @ViewBuilder content: () -> Content) {
        self.title = title
        self.icon = icon
        self.content = content()
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: icon)
                    .foregroundColor(.blue)
                Text(title)
                    .font(.headline)
            }
            
            content
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

struct InfoRow: View {
    let label: String
    let value: String
    
    var body: some View {
        HStack {
            Text(label)
                .foregroundColor(.secondary)
            Spacer()
            Text(value)
                .fontWeight(.medium)
        }
        .font(.subheadline)
    }
}

struct InterestTags: View {
    let interests: [String]
    
    var body: some View {
        ProfileFlowLayout(items: interests)
    }
}

// Flow Layout for Tags in Profile
struct ProfileFlowLayout: View {
    let items: [String]
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(items, id: \.self) { item in
                    Text(item)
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

#Preview {
    ProfileView()
        .modelContainer(for: [UserProfile.self], inMemory: true)
}

