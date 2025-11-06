//
//  EditProfileView.swift
//
//

import SwiftUI
import SwiftData

struct EditProfileView: View {
    @Environment(\.dismiss) private var dismiss
    @Bindable var profile: UserProfile
    
    @State private var name: String
    @State private var year: String
    @State private var major: String
    @State private var bio: String
    
    init(profile: UserProfile) {
        self.profile = profile
        _name = State(initialValue: profile.name)
        _year = State(initialValue: profile.year)
        _major = State(initialValue: profile.major)
        _bio = State(initialValue: profile.bio)
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Basic Information") {
                    TextField("Name", text: $name)
                    TextField("Major", text: $major)
                    
                    Picker("Year", selection: $year) {
                        Text("Select").tag("")
                        ForEach(YearOption.allCases, id: \.self) { yearOption in
                            Text(yearOption.rawValue).tag(yearOption.rawValue)
                        }
                    }
                }
                
                Section("About") {
                    TextField("Bio", text: $bio, axis: .vertical)
                        .lineLimit(3...6)
                }
                
                Section("Manage Content") {
                    NavigationLink {
                        EditInterestsView(profile: profile)
                    } label: {
                        HStack {
                            Image(systemName: "heart.fill")
                            Text("Edit Interests")
                        }
                    }
                    
                    NavigationLink {
                        EditClubsView(profile: profile)
                    } label: {
                        HStack {
                            Image(systemName: "person.3.fill")
                            Text("Edit Clubs")
                        }
                    }
                }
            }
            .navigationTitle("Edit Profile")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") {
                        saveProfile()
                        dismiss()
                    }
                }
            }
        }
    }
    
    private func saveProfile() {
        profile.name = name
        profile.year = year
        profile.major = major
        profile.bio = bio
    }
}

#Preview {
    EditProfileView(profile: UserProfile(
        name: "John Doe",
        email: "john@university.edu",
        school: "Stanford University",
        year: "Junior",
        major: "Computer Science"
    ))
    .modelContainer(for: [UserProfile.self], inMemory: true)
}






