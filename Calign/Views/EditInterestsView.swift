//
//  EditInterestsView.swift
//
//

import SwiftUI
import SwiftData

struct EditInterestsView: View {
    @Bindable var profile: UserProfile
    @State private var selectedInterests: Set<String>
    
    init(profile: UserProfile) {
        self.profile = profile
        _selectedInterests = State(initialValue: Set(profile.interests))
    }
    
    var body: some View {
        Form {
            Section {
                Text("Select your interests to receive personalized event recommendations")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            Section {
                ForEach(InterestCategory.allCases, id: \.self) { category in
                    Button {
                        toggleInterest(category.rawValue)
                    } label: {
                        HStack {
                            Image(systemName: category.icon)
                                .foregroundColor(selectedInterests.contains(category.rawValue) ? .blue : .gray)
                            Text(category.rawValue)
                            Spacer()
                            if selectedInterests.contains(category.rawValue) {
                                Image(systemName: "checkmark")
                                    .foregroundColor(.blue)
                            }
                        }
                    }
                    .foregroundColor(.primary)
                }
            }
        }
        .navigationTitle("Edit Interests")
        .onChange(of: selectedInterests) { _, newValue in
            profile.interests = Array(newValue)
        }
    }
    
    private func toggleInterest(_ interest: String) {
        if selectedInterests.contains(interest) {
            selectedInterests.remove(interest)
        } else {
            selectedInterests.insert(interest)
        }
    }
}

#Preview {
    NavigationStack {
        EditInterestsView(profile: UserProfile(
            name: "John Doe",
            email: "john@university.edu",
            school: "Stanford University"
        ))
    }
    .modelContainer(for: [UserProfile.self], inMemory: true)
}






