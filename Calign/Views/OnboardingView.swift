//
//  OnboardingView.swift
//
//

import SwiftUI
import SwiftData

struct OnboardingView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    
    @State private var currentStep = 0
    @State private var name = ""
    @State private var email = ""
    @State private var school = ""
    @State private var year = ""
    @State private var major = ""
    @State private var selectedInterests: Set<String> = []
    @State private var connectedCalendar = false
    
    let totalSteps = 4
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Progress Bar
                ProgressView(value: Double(currentStep + 1), total: Double(totalSteps))
                    .tint(.blue)
                    .padding()
                
                // Content
                TabView(selection: $currentStep) {
                    WelcomeStep()
                        .tag(0)
                    
                    SchoolInfoStep(name: $name, email: $email, school: $school)
                        .tag(1)
                    
                    YearAndMajorStep(year: $year, major: $major)
                        .tag(2)
                    
                    InterestsStep(selectedInterests: $selectedInterests, connectedCalendar: $connectedCalendar)
                        .tag(3)
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
                
                // Navigation Buttons
                HStack(spacing: 16) {
                    if currentStep > 0 {
                        Button("Back") {
                            withAnimation {
                                currentStep -= 1
                            }
                        }
                        .buttonStyle(.bordered)
                    }
                    
                    Spacer()
                    
                    Button(currentStep == totalSteps - 1 ? "Get Started" : "Next") {
                        handleNext()
                    }
                    .buttonStyle(.borderedProminent)
                    .disabled(!canProceed)
                }
                .padding()
            }
            .navigationBarBackButtonHidden(true)
        }
    }
    
    private var canProceed: Bool {
        switch currentStep {
        case 0: return true
        case 1: return !name.isEmpty && !email.isEmpty && !school.isEmpty
        case 2: return !year.isEmpty
        case 3: return !selectedInterests.isEmpty
        default: return true
        }
    }
    
    private func handleNext() {
        if currentStep < totalSteps - 1 {
            withAnimation {
                currentStep += 1
            }
        } else {
            completeOnboarding()
        }
    }
    
    private func completeOnboarding() {
        let profile = UserProfile(
            name: name,
            email: email,
            school: school,
            year: year,
            major: major,
            interests: Array(selectedInterests),
            hasCompletedOnboarding: true,
            isGoogleCalendarConnected: connectedCalendar
        )
        
        modelContext.insert(profile)
        
        dismiss()
    }
}

// Welcome Step
struct WelcomeStep: View {
    var body: some View {
        VStack(spacing: 24) {
            Spacer()
            
            Image(systemName: "calendar.badge.plus")
                .font(.system(size: 80))
                .foregroundColor(.blue)
            
            Text("Welcome to Calign")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            Text("Align your schedule with friends and discover events that fit your interests")
                .font(.body)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
            
            Spacer()
        }
    }
}

// School Info Step
struct SchoolInfoStep: View {
    @Binding var name: String
    @Binding var email: String
    @Binding var school: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            Text("Tell us about yourself")
                .font(.title2)
                .fontWeight(.bold)
                .padding(.top, 40)
            
            VStack(alignment: .leading, spacing: 16) {
                TextField("Full Name", text: $name)
                    .textFieldStyle(.roundedBorder)
                
                TextField("School Email", text: $email)
                    .textFieldStyle(.roundedBorder)
                    .keyboardType(.emailAddress)
                    .autocapitalization(.none)
                
                TextField("School Name", text: $school)
                    .textFieldStyle(.roundedBorder)
            }
            
            Spacer()
        }
        .padding()
    }
}

// Year and Major Step
struct YearAndMajorStep: View {
    @Binding var year: String
    @Binding var major: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            Text("Academic Information")
                .font(.title2)
                .fontWeight(.bold)
                .padding(.top, 40)
            
            VStack(alignment: .leading, spacing: 16) {
                Picker("Year", selection: $year) {
                    Text("Select Year").tag("")
                    ForEach(YearOption.allCases, id: \.self) { option in
                        Text(option.rawValue).tag(option.rawValue)
                    }
                }
                .pickerStyle(.menu)
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(10)
                
                TextField("Major (Optional)", text: $major)
                    .textFieldStyle(.roundedBorder)
            }
            
            Spacer()
        }
        .padding()
    }
}

// Interests Step
struct InterestsStep: View {
    @Binding var selectedInterests: Set<String>
    @Binding var connectedCalendar: Bool
    
    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            Text("Select your interests")
                .font(.title2)
                .fontWeight(.bold)
                .padding(.top, 40)
            
            Text("We'll recommend events based on your interests")
                .font(.subheadline)
                .foregroundColor(.secondary)
            
            ScrollView {
                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                    ForEach(InterestCategory.allCases, id: \.self) { category in
                        InterestCard(
                            category: category,
                            isSelected: selectedInterests.contains(category.rawValue),
                            onTap: {
                                toggleInterest(category.rawValue)
                            }
                        )
                    }
                }
            }
            
            Divider()
            
            // Calendar Connection
            Toggle("Connect Google Calendar", isOn: $connectedCalendar)
                .font(.subheadline)
                .padding(.vertical, 8)
        }
        .padding()
    }
    
    private func toggleInterest(_ interest: String) {
        if selectedInterests.contains(interest) {
            selectedInterests.remove(interest)
        } else {
            selectedInterests.insert(interest)
        }
    }
}

struct InterestCard: View {
    let category: InterestCategory
    let isSelected: Bool
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 8) {
                Image(systemName: category.icon)
                    .font(.title)
                    .foregroundColor(isSelected ? .blue : .gray)
                Text(category.rawValue)
                    .font(.caption)
                    .fontWeight(.medium)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 20)
            .background(isSelected ? Color.blue.opacity(0.1) : Color(.systemGray6))
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(isSelected ? Color.blue : Color.clear, lineWidth: 2)
            )
            .cornerRadius(12)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    OnboardingView()
        .modelContainer(for: [UserProfile.self], inMemory: true)
}






