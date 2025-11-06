//
//  EventsListView.swift
//
//

import SwiftUI
import SwiftData

struct EventsListView: View {
    @Query private var events: [Event]
    @State private var selectedFilter: EventType?
    @State private var showingTodayOnly = false
    
    // Filter events based on selection
    private var filteredEvents: [Event] {
        var result = events
        
        if let filter = selectedFilter {
            result = result.filter { $0.eventType == filter }
        }
        
        if showingTodayOnly {
            let today = Calendar.current.startOfDay(for: Date())
            result = result.filter { Calendar.current.isDate($0.date, inSameDayAs: today) }
        }
        
        return result.sorted { $0.date < $1.date }
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    // Filter section
                    filterSection
                    
                    // Header
                    headerSection
                    
                    // Recommended Events
                    if filteredEvents.isEmpty {
                        emptyStateView
                    } else {
                        eventsList
                    }
                }
                .padding()
            }
            .navigationTitle("Events")
            .navigationBarTitleDisplayMode(.large)
        }
    }
    
    private var filterSection: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                FilterChip(
                    title: "All",
                    icon: "list.bullet",
                    isSelected: selectedFilter == nil,
                    action: { selectedFilter = nil }
                )
                
                FilterChip(
                    title: "Today",
                    icon: "calendar",
                    isSelected: showingTodayOnly,
                    action: { showingTodayOnly.toggle() }
                )
                
                ForEach(EventType.allCases, id: \.self) { type in
                    FilterChip(
                        title: type.rawValue,
                        icon: type.icon,
                        isSelected: selectedFilter == type,
                        action: {
                            selectedFilter = (selectedFilter == type) ? nil : type
                        }
                    )
                }
            }
            .padding(.horizontal)
        }
    }
    
    private var headerSection: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(showingTodayOnly ? "Today's Events" : "Upcoming Events")
                .font(.title2)
                .fontWeight(.bold)
            
            Text("Recommended for your free time")
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
    
    private var eventsList: some View {
        LazyVStack(spacing: 16) {
            ForEach(filteredEvents) { event in
                EventCardView(event: event)
            }
        }
    }
    
    private var emptyStateView: some View {
        VStack(spacing: 16) {
            Image(systemName: "calendar.badge.exclamationmark")
                .font(.system(size: 60))
                .foregroundColor(.gray.opacity(0.5))
            
            Text("No events found")
                .font(.headline)
            
            Text(selectedFilter == nil ? "Check back later for new events!" : "Try adjusting your filters")
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 40)
    }
}

// Filter Chip Component
struct FilterChip: View {
    let title: String
    let icon: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 6) {
                Image(systemName: icon)
                    .font(.caption)
                Text(title)
                    .font(.subheadline)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(isSelected ? Color.blue : Color(.systemGray6))
            .foregroundColor(isSelected ? .white : .primary)
            .cornerRadius(20)
        }
    }
}

#Preview {
    EventsListView()
        .modelContainer(for: [Event.self], inMemory: true)
}






