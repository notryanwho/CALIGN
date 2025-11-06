//
//  Friend.swift
//  Calign
//
//  Created by Ryan Wu on 10/21/25.
//

import Foundation
import SwiftData

@Model
final class Friend {
    var id: UUID
    var name: String
    var profileImageURL: String?
    var status: FriendStatus
    var lastActive: Date
    var school: String?
    var mutualFriends: Int
    
    init(name: String, profileImageURL: String? = nil, school: String? = nil) {
        self.id = UUID()
        self.name = name
        self.profileImageURL = profileImageURL
        self.status = .offline
        self.lastActive = Date()
        self.school = school
        self.mutualFriends = 0
    }
}

enum FriendStatus: String, Codable {
    case online
    case busy
    case free
    case offline
}

@Model
final class SuggestedConnection {
    var id: UUID
    var name: String
    var profileImageURL: String?
    var school: String?
    var mutualConnections: Int
    var sharedInterests: [String]
    
    init(name: String, profileImageURL: String? = nil, school: String? = nil, mutualConnections: Int = 0, sharedInterests: [String] = []) {
        self.id = UUID()
        self.name = name
        self.profileImageURL = profileImageURL
        self.school = school
        self.mutualConnections = mutualConnections
        self.sharedInterests = sharedInterests
    }
}


