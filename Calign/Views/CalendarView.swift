//
//  CalendarView.swift
//
//

import SwiftUI
import SwiftData

struct CalendarView: View {
    @State private var selectedDate = Date()
    @State private var currentMonth = Date()
    @Query(sort: \CalendarEvent.date) private var allEvents: [CalendarEvent]
    
    private var monthEvents: [CalendarEvent] {
        allEvents.filter { Calendar.current.isDate($0.date, equalTo: selectedDate, toGranularity: .month) }
    }
    
    private var dayEvents: [CalendarEvent] {
        allEvents.filter { Calendar.current.isDate($0.date, equalTo: selectedDate, toGranularity: .day) }
            .sorted { $0.timeSlot < $1.timeSlot }
    }
    
    private var freeTimeSlots: [String] {
        ["9:00 AM - 10:00 AM", "2:00 PM - 4:00 PM", "7:00 PM - 9:00 PM"]
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Month Header
                monthHeader
                
                // Calendar Grid
                calendarGrid
                
                Divider()
                
                // Events for Selected Day
                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        // Selected Date Header
                        selectedDateHeader
                        
                        // Day's Events
                        if dayEvents.isEmpty {
                            emptyDayView
                        } else {
                            eventsList
                        }
                        
                        // Free Time Slots
                        freeTimeSection
                    }
                    .padding()
                }
            }
            .navigationTitle("Calendar")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        addEvent()
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title3)
                    }
                }
            }
        }
    }
    
    private var monthHeader: some View {
        HStack {
            Button {
                withAnimation {
                    currentMonth = Calendar.current.date(byAdding: .month, value: -1, to: currentMonth) ?? currentMonth
                }
            } label: {
                Image(systemName: "chevron.left")
                    .font(.title3)
            }
            
            Spacer()
            
            Text(currentMonth.formatted(.dateTime.month(.wide).year()))
                .font(.title2)
                .fontWeight(.semibold)
            
            Spacer()
            
            Button {
                withAnimation {
                    currentMonth = Calendar.current.date(byAdding: .month, value: 1, to: currentMonth) ?? currentMonth
                }
            } label: {
                Image(systemName: "chevron.right")
                    .font(.title3)
            }
        }
        .padding()
    }
    
    private var calendarGrid: some View {
        VStack(spacing: 8) {
            // Weekday Headers
            HStack(spacing: 0) {
                ForEach(["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"], id: \.self) { day in
                    Text(day)
                        .font(.caption)
                        .fontWeight(.semibold)
                        .foregroundColor(.secondary)
                        .frame(maxWidth: .infinity)
                }
            }
            
            // Days Grid
            let days = daysInMonth(for: currentMonth)
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 7), spacing: 8) {
                ForEach(days, id: \.self) { day in
                    DayCell(
                        date: day,
                        isSelected: Calendar.current.isDate(day, inSameDayAs: selectedDate),
                        hasEvent: monthEvents.contains { Calendar.current.isDate($0.date, inSameDayAs: day) },
                        isToday: Calendar.current.isDate(day, inSameDayAs: Date()),
                        isCurrentMonth: Calendar.current.isDate(day, equalTo: currentMonth, toGranularity: .month)
                    )
                    .onTapGesture {
                        selectedDate = day
                    }
                }
            }
        }
        .padding()
    }
    
    private var selectedDateHeader: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(selectedDate.formatted(.dateTime.month().day()))
                    .font(.title2)
                    .fontWeight(.bold)
                
                Text(selectedDate.formatted(.dateTime.weekday(.wide)))
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            Text("\(dayEvents.count) event\(dayEvents.count == 1 ? "" : "s")")
                .font(.caption)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(Color.blue.opacity(0.1))
                .foregroundColor(.blue)
                .cornerRadius(12)
        }
    }
    
    private var eventsList: some View {
        VStack(spacing: 12) {
            ForEach(dayEvents) { event in
                CalendarEventRow(event: event)
            }
        }
    }
    
    private var emptyDayView: some View {
        VStack(spacing: 16) {
            Image(systemName: "calendar")
                .font(.system(size: 50))
                .foregroundColor(.gray.opacity(0.5))
            
            Text("No events scheduled")
                .font(.headline)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 40)
    }
    
    private var freeTimeSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Free Time")
                .font(.headline)
                .foregroundColor(.green)
            
            ForEach(freeTimeSlots, id: \.self) { slot in
                HStack {
                    Image(systemName: "clock.badge.checkmark.fill")
                        .foregroundColor(.green)
                    Text(slot)
                        .font(.subheadline)
                }
                .padding()
                .background(Color.green.opacity(0.1))
                .cornerRadius(8)
            }
        }
        .padding(.top)
    }
    
    private func daysInMonth(for date: Date) -> [Date] {
        let calendar = Calendar.current
        let startOfMonth = calendar.date(from: calendar.dateComponents([.year, .month], from: date))!
        let range = calendar.range(of: .day, in: .month, for: startOfMonth)!
        let days = range.map { day -> Date in
            calendar.date(byAdding: .day, value: day - 1, to: startOfMonth)!
        }
        
        let firstWeekday = calendar.component(.weekday, from: startOfMonth)
        let paddingDays = (firstWeekday - 1 + 7) % 7
        let prefix = (0..<paddingDays).compactMap { day in
            calendar.date(byAdding: .day, value: -(paddingDays - day), to: startOfMonth)
        }
        
        return prefix + days
    }
    
    private func addEvent() {
        // TODO: Implement add event
    }
}

struct DayCell: View {
    let date: Date
    let isSelected: Bool
    let hasEvent: Bool
    let isToday: Bool
    let isCurrentMonth: Bool
    
    var body: some View {
        ZStack {
            Circle()
                .fill(isSelected ? Color.blue : (isToday ? Color.blue.opacity(0.2) : Color.clear))
                .frame(width: 36, height: 36)
            
            Text("\(Calendar.current.component(.day, from: date))")
                .font(.subheadline)
                .fontWeight(isToday ? .bold : .regular)
                .foregroundColor(
                    isSelected ? .white :
                    (isCurrentMonth ? .primary : .gray)
                )
            
            if hasEvent && !isSelected {
                Circle()
                    .fill(Color.blue)
                    .frame(width: 4, height: 4)
                    .offset(y: 12)
            }
        }
    }
}

struct CalendarEventRow: View {
    let event: CalendarEvent
    
    var body: some View {
        HStack(spacing: 12) {
            // Color Indicator
            Rectangle()
                .fill(colorForType)
                .frame(width: 4)
                .cornerRadius(2)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(event.title)
                    .font(.headline)
                Text(event.timeSlot)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(8)
    }
    
    private var colorForType: Color {
        switch event.type {
        case "class": return .blue
        case "event": return .orange
        case "study": return .purple
        default: return .green
        }
    }
}

#Preview {
    CalendarView()
        .modelContainer(for: [CalendarEvent.self], inMemory: true)
}






