//
//  MainTabView.swift
//
//

import SwiftUI
import SwiftData
import UserNotifications

struct MainTabView: View {
    @State private var selectedTab = 0
    @Query(filter: #Predicate<Alert> { $0.statusRaw == "unread" }) private var unreadAlerts: [Alert]
    
    var body: some View {
        TabView(selection: $selectedTab) {
            // Home Tab
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
                .tag(0)
            
            // Friends Tab
            FriendsListView()
                .tabItem {
                    Label("Friends", systemImage: "person.2.fill")
                }
                .tag(1)
            
            // Events Tab
            EventsListView()
                .tabItem {
                    Label("Events", systemImage: "star.fill")
                }
                .tag(2)
            
            // Alerts Tab
            AlertsView()
                .tabItem {
                    Label("Alerts", systemImage: "bell.fill")
                }
                .tag(3)
                .badge(unreadAlerts.count)
            
            // Calendar Tab
            CalendarView()
                .tabItem {
                    Label("Calendar", systemImage: "calendar")
                }
                .tag(4)
            
            // Profile Tab
            ProfileView()
                .tabItem {
                    Label("Profile", systemImage: "person.circle.fill")
                }
                .tag(5)
        }
        .onAppear {
            requestNotificationPermission()
        }
    }
    
    private func requestNotificationPermission() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) { granted, _ in
            if granted {
                print("Notification permission granted")
            }
        }
    }
}

#Preview {
    MainTabView()
        .modelContainer(for: [Alert.self])
}

