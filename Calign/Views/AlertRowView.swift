//
//  AlertRowView.swift
//
//

import SwiftUI

struct AlertRowView: View {
    let alert: Alert
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 12) {
                // Icon
                alertIcon
                
                // Content
                VStack(alignment: .leading, spacing: 4) {
                    HStack {
                        Text(alert.title)
                            .font(.headline)
                            .foregroundColor(alert.status == .unread ? .primary : .secondary)
                        
                        if alert.status == .unread {
                            Circle()
                                .fill(Color.blue)
                                .frame(width: 8, height: 8)
                        }
                    }
                    
                    Text(alert.message)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .lineLimit(2)
                    
                    Text(alert.timestamp, style: .relative)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                
                Spacer()
                
                // Action Button
                if let actionText = alert.actionButtonText {
                    Button(action: {
                        handleAction()
                    }) {
                        Text(actionText)
                            .font(.caption)
                            .fontWeight(.semibold)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(Color.blue.opacity(0.1))
                            .foregroundColor(.blue)
                            .cornerRadius(8)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.vertical, 8)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
    
    private var alertIcon: some View {
        ZStack {
            Circle()
                .fill(backgroundColor)
                .frame(width: 44, height: 44)
            
            Image(systemName: alert.type.icon)
                .font(.title3)
                .foregroundColor(colorForType)
        }
    }
    
    private var backgroundColor: Color {
        switch alert.type {
        case .event, .eventInvite: return .blue.opacity(0.15)
        case .friendRequest: return .green.opacity(0.15)
        case .message: return .purple.opacity(0.15)
        case .reminder: return .orange.opacity(0.15)
        case .friendActivity: return .cyan.opacity(0.15)
        }
    }
    
    private var colorForType: Color {
        switch alert.type {
        case .event, .eventInvite: return .blue
        case .friendRequest: return .green
        case .message: return .purple
        case .reminder: return .orange
        case .friendActivity: return .cyan
        }
    }
    
    private func handleAction() {
        // Handle action based on alert type
        switch alert.type {
        case .friendRequest:
            // Accept friend request logic
            break
        case .eventInvite:
            // RSVP to event logic
            break
        case .message:
            // Open message thread
            break
        case .event:
            // View event details
            break
        case .reminder:
            // View reminder details
            break
        case .friendActivity:
            // View friend activity
            break
        }
    }
}

#Preview {
    List {
        AlertRowView(alert: Alert(
            type: .event,
            title: "New Event Tomorrow",
            message: "Tech Career Fair starts tomorrow at 2:00 PM",
            status: .unread
        )) { }
        
        AlertRowView(alert: Alert(
            type: .friendRequest,
            title: "Friend Request",
            message: "Sarah Chen wants to add you as a friend",
            status: .unread,
            actionButtonText: "Accept"
        )) { }
    }
}






