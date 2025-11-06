//
//  EditClubsView.swift
//
//

import SwiftUI
import SwiftData

struct EditClubsView: View {
    @Bindable var profile: UserProfile
    @State private var clubsText: String
    @FocusState private var isTextFieldFocused: Bool
    
    init(profile: UserProfile) {
        self.profile = profile
        _clubsText = State(initialValue: profile.clubs.joined(separator: ", "))
    }
    
    var body: some View {
        Form {
            Section {
                Text("Enter your clubs, separated by commas")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            Section {
                TextField("e.g., Computer Science Club, Photography Society", text: $clubsText, axis: .vertical)
                    .focused($isTextFieldFocused)
                    .lineLimit(2...4)
            }
            
            Section("Examples") {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Computer Science Club")
                    Text("Photography Society")
                    Text("Intramural Basketball")
                    Text("Student Government")
                }
                .font(.caption)
                .foregroundColor(.secondary)
            }
        }
        .navigationTitle("Edit Clubs")
        .toolbar {
            ToolbarItem(placement: .keyboard) {
                HStack {
                    Spacer()
                    Button("Done") {
                        isTextFieldFocused = false
                        saveClubs()
                    }
                }
            }
        }
    }
    
    private func saveClubs() {
        profile.clubs = clubsText
            .components(separatedBy: ",")
            .map { $0.trimmingCharacters(in: .whitespaces) }
            .filter { !$0.isEmpty }
    }
}

#Preview {
    NavigationStack {
        EditClubsView(profile: UserProfile(
            name: "John Doe",
            email: "john@university.edu",
            school: "Stanford University"
        ))
    }
    .modelContainer(for: [UserProfile.self], inMemory: true)
}






