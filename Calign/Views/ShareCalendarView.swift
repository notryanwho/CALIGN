//
//  ShareCalendarView.swift
//
//

import SwiftUI

struct ShareCalendarView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var selectedFriends: Set<String> = []
    
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 20) {
                Text("Share your calendar with friends")
                    .font(.title2)
                    .fontWeight(.bold)
                    .padding()
                
                VStack(alignment: .leading, spacing: 12) {
                    Label("Calendar will be visible to selected friends", systemImage: "info.circle")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .padding()
                        .background(Color.blue.opacity(0.1))
                        .cornerRadius(12)
                    
                    // Friend selection list
                    Text("Coming Soon")
                        .font(.headline)
                        .padding()
                }
                .padding()
                
                Spacer()
                
                Button {
                    shareCalendar()
                    dismiss()
                } label: {
                    Text("Share Calendar")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }
                .padding()
            }
            .navigationTitle("Share Calendar")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
        }
    }
    
    private func shareCalendar() {
        // TODO: Implement calendar sharing
        print("Sharing calendar with selected friends")
    }
}

#Preview {
    ShareCalendarView()
}






