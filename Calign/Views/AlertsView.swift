//
//  AlertsView.swift
//
//

import SwiftUI
import SwiftData
import UserNotifications

struct AlertsView: View {
    @Query(sort: \Alert.timestamp, order: .reverse) private var alerts: [Alert]
    @Environment(\.modelContext) private var modelContext
    @State private var selectedFilter: AlertType?
    @State private var showUnreadOnly = false
    @State private var showingPermissionAlert = false
    @State private var notificationPermissionStatus: UNAuthorizationStatus = .notDetermined
    
    // Filtered alerts
    private var filteredAlerts: [Alert] {
        var result = alerts
        
        if let filter = selectedFilter {
            result = result.filter { $0.type == filter }
        }
        
        if showUnreadOnly {
            result = result.filter { $0.status == .unread }
        }
        
        return result
    }
    
    // Unread count
    private var unreadCount: Int {
        alerts.filter { $0.status == .unread }.count
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Filter Section
                filterSection
                
                // Content
                if filteredAlerts.isEmpty {
                    emptyStateView
                } else {
                    alertsList
                }
            }
            .navigationTitle("Notifications")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Menu {
                        Button {
                            markAllAsRead()
                        } label: {
                            Label("Mark All as Read", systemImage: "checkmark.circle")
                        }
                        
                        Button {
                            showUnreadOnly.toggle()
                        } label: {
                            Label(showUnreadOnly ? "Show All" : "Show Unread Only", systemImage: showUnreadOnly ? "eye" : "eye.slash")
                        }
                        
                        Button {
                            requestNotificationPermission()
                        } label: {
                            Label("Notification Settings", systemImage: "bell.fill")
                        }
                    } label: {
                        ZStack(alignment: .topTrailing) {
                            Image(systemName: "ellipsis.circle")
                                .font(.title3)
                            
                            if unreadCount > 0 && !showUnreadOnly {
                                Circle()
                                    .fill(Color.red)
                                    .frame(width: 8, height: 8)
                                    .offset(x: 4, y: -4)
                            }
                        }
                    }
                }
            }
            .onAppear {
                checkNotificationPermission()
            }
            .alert("Enable Notifications", isPresented: $showingPermissionAlert) {
                Button("Not Now", role: .cancel) { }
                Button("Settings") {
                    openNotificationSettings()
                }
            } message: {
                Text("Enable notifications to stay updated about events, friend requests, and messages.")
            }
        }
    }
    
    private var filterSection: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                AlertFilterChip(
                    title: "All",
                    count: alerts.count,
                    isSelected: selectedFilter == nil,
                    action: { selectedFilter = nil }
                )
                
                AlertFilterChip(
                    title: "Unread",
                    count: unreadCount,
                    isSelected: showUnreadOnly,
                    action: { showUnreadOnly.toggle() }
                )
                
                ForEach(AlertType.allCases, id: \.self) { type in
                    AlertFilterChip(
                        title: type.rawValue,
                        count: alerts.filter { $0.type == type }.count,
                        isSelected: selectedFilter == type,
                        action: {
                            selectedFilter = (selectedFilter == type) ? nil : type
                        }
                    )
                }
            }
            .padding()
        }
        .background(Color(.systemGray6))
    }
    
    private var alertsList: some View {
        List {
            ForEach(filteredAlerts) { alert in
                AlertRowView(alert: alert) {
                    if alert.status == .unread {
                        markAsRead(alert)
                    }
                }
                .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                    Button(role: .destructive) {
                        deleteAlert(alert)
                    } label: {
                        Label("Delete", systemImage: "trash")
                    }
                    
                    if alert.status == .unread {
                        Button {
                            markAsRead(alert)
                        } label: {
                            Label("Mark Read", systemImage: "checkmark")
                        }
                        .tint(.blue)
                    }
                }
            }
        }
        .listStyle(.plain)
    }
    
    private var emptyStateView: some View {
        VStack(spacing: 20) {
            Spacer()
            
            Image(systemName: "bell.slash.fill")
                .font(.system(size: 60))
                .foregroundColor(.gray.opacity(0.5))
            
            Text("No Notifications")
                .font(.title2)
                .fontWeight(.semibold)
            
            Text(selectedFilter == nil ? "You're all caught up!" : "No notifications matching this filter")
                .font(.subheadline)
                .foregroundColor(.secondary)
            
            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    
    private func markAsRead(_ alert: Alert) {
        alert.status = .read
    }
    
    private func markAllAsRead() {
        for alert in alerts where alert.status == .unread {
            alert.status = .read
        }
    }
    
    private func deleteAlert(_ alert: Alert) {
        modelContext.delete(alert)
    }
    
    private func checkNotificationPermission() {
        UNUserNotificationCenter.current().getNotificationSettings { settings in
            notificationPermissionStatus = settings.authorizationStatus
        }
    }
    
    private func requestNotificationPermission() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) { granted, _ in
            if granted {
                DispatchQueue.main.async {
                    notificationPermissionStatus = .authorized
                }
            } else {
                DispatchQueue.main.async {
                    showingPermissionAlert = true
                }
            }
        }
    }
    
    private func openNotificationSettings() {
        if let url = URL(string: UIApplication.openSettingsURLString) {
            UIApplication.shared.open(url)
        }
    }
}

// Filter Chip Component for Alerts
struct AlertFilterChip: View {
    let title: String
    let count: Int
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 6) {
                Text(title)
                    .font(.subheadline)
                if count > 0 {
                    Text("(\(count))")
                        .font(.caption)
                }
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(isSelected ? Color.blue : Color(.systemGray5))
            .foregroundColor(isSelected ? .white : .primary)
            .cornerRadius(20)
        }
    }
}

#Preview {
    AlertsView()
        .modelContainer(for: [Alert.self], inMemory: true)
}

