//
//  ContentView.swift
//  Calign
//
//  Created by Ryan Wu on 10/21/25.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    var body: some View {
        MainTabView()
    }
}

#Preview {
    ContentView()
        .modelContainer(for: [Item.self, Friend.self, SuggestedConnection.self, Event.self, UserProfile.self, Alert.self, Conversation.self, Message.self], inMemory: true)
}
