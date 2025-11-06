//
//  UserProfile.swift
//  Calign
//
//  Created by Ryan Wu on 10/21/25.
//

import Foundation
import SwiftData

@Model
final class UserProfile {
    var id: UUID
    var name: String
    var email: String
    var school: String
    var year: String // Freshman, Sophomore, Junior, Senior, Graduate
    var major: String
    var profileImageURL: String?
    var bio: String
    var interestsRaw: String // Store as comma-separated string
    var clubsRaw: String // Store as comma-separated string
    var hasCompletedOnboarding: Bool
    var isGoogleCalendarConnected: Bool
    var createdDate: Date
    
    // Computed properties
    var interests: [String] {
        get { interestsRaw.isEmpty ? [] : interestsRaw.components(separatedBy: ",") }
        set { interestsRaw = newValue.joined(separator: ",") }
    }
    
    var clubs: [String] {
        get { clubsRaw.isEmpty ? [] : clubsRaw.components(separatedBy: ",") }
        set { clubsRaw = newValue.joined(separator: ",") }
    }
    
    init(
        name: String,
        email: String,
        school: String,
        year: String = "",
        major: String = "",
        profileImageURL: String? = nil,
        bio: String = "",
        interests: [String] = [],
        clubs: [String] = [],
        hasCompletedOnboarding: Bool = false,
        isGoogleCalendarConnected: Bool = false
    ) {
        self.id = UUID()
        self.name = name
        self.email = email
        self.school = school
        self.year = year
        self.major = major
        self.profileImageURL = profileImageURL
        self.bio = bio
        self.interestsRaw = interests.joined(separator: ",")
        self.clubsRaw = clubs.joined(separator: ",")
        self.hasCompletedOnboarding = hasCompletedOnboarding
        self.isGoogleCalendarConnected = isGoogleCalendarConnected
        self.createdDate = Date()
    }
}

enum YearOption: String, CaseIterable {
    case freshman = "Freshman"
    case sophomore = "Sophomore"
    case junior = "Junior"
    case senior = "Senior"
    case graduate = "Graduate"
}

enum InterestCategory: String, CaseIterable {
    case tech = "Technology"
    case business = "Business"
    case arts = "Arts"
    case sports = "Sports"
    case food = "Food"
    case music = "Music"
    case gaming = "Gaming"
    case social = "Social Events"
    
    var icon: String {
        switch self {
        case .tech: return "laptopcomputer"
        case .business: return "briefcase"
        case .arts: return "paintpalette"
        case .sports: return "figure.run"
        case .food: return "fork.knife"
        case .music: return "music.note"
        case .gaming: return "gamecontroller"
        case .social: return "person.2"
        }
    }
}






