//
//  SearchView.swift
//
//

import SwiftUI
import SwiftData

struct SearchView: View {
    @State private var searchText = ""
    @Query private var allFriends: [Friend]
    @Query private var allEvents: [Event]
    
    private var searchResults: SearchResults {
        if searchText.isEmpty {
            return SearchResults(people: [], events: [])
        }
        
        let people = allFriends.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
        let events = allEvents.filter { $0.name.localizedCaseInsensitiveContains(searchText) || $0.tags.contains(where: { $0.localizedCaseInsensitiveContains(searchText) }) }
        
        return SearchResults(people: people, events: events)
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Search Bar
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.gray)
                    TextField("Search for people, events, clubs...", text: $searchText)
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(10)
                .padding()
                
                // Results
                if searchText.isEmpty {
                    emptySearchView
                } else {
                    resultsView
                }
            }
            .navigationTitle("Search")
        }
    }
    
    private var emptySearchView: some View {
        VStack(spacing: 20) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 60))
                .foregroundColor(.gray.opacity(0.5))
            
            Text("Search Everything")
                .font(.title2)
                .fontWeight(.semibold)
            
            Text("Search for friends, events, clubs, and more")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding()
    }
    
    private var resultsView: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                // People Section
                if !searchResults.people.isEmpty {
                    SectionView(title: "People", icon: "person.2") {
                        ForEach(searchResults.people) { person in
                            SearchPersonRow(person: person)
                        }
                    }
                }
                
                // Events Section
                if !searchResults.events.isEmpty {
                    SectionView(title: "Events", icon: "calendar") {
                        ForEach(searchResults.events) { event in
                            SearchEventRow(event: event)
                        }
                    }
                }
                
                if searchResults.people.isEmpty && searchResults.events.isEmpty {
                    Text("No results found")
                        .font(.headline)
                        .foregroundColor(.secondary)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 40)
                }
            }
            .padding()
        }
    }
}

struct SearchResults {
    let people: [Friend]
    let events: [Event]
}

struct SectionView<Content: View>: View {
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
    }
}

struct SearchPersonRow: View {
    let person: Friend
    
    var body: some View {
        NavigationLink {
            FriendCalendarView(friend: person)
        } label: {
            HStack {
                Circle()
                    .fill(Color.blue.opacity(0.2))
                    .frame(width: 44, height: 44)
                    .overlay(
                        Text(person.name.prefix(1))
                            .font(.headline)
                            .foregroundColor(.blue)
                    )
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(person.name)
                        .font(.body)
                    if let school = person.school {
                        Text(school)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                
                Spacer()
            }
            .padding(.vertical, 8)
        }
        .buttonStyle(.plain)
    }
}

struct SearchEventRow: View {
    let event: Event
    
    var body: some View {
        NavigationLink {
            EventDetailView(event: event)
        } label: {
            HStack {
                EventTypeBadge(eventType: event.eventType)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(event.name)
                        .font(.body)
                    Text(event.date.formatted(date: .abbreviated, time: .omitted))
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                
                Spacer()
            }
            .padding(.vertical, 8)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    SearchView()
        .modelContainer(for: [Friend.self, Event.self], inMemory: true)
}






