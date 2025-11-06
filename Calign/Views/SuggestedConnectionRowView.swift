//
//  SuggestedConnectionRowView.swift
//
//

import SwiftUI

struct SuggestedConnectionRowView: View {
    let suggestion: SuggestedConnection
    @State private var showingRequestSent = false
    
    var body: some View {
        HStack(spacing: 12) {
            // Profile Image
            Circle()
                .fill(Color.purple.opacity(0.2))
                .frame(width: 50, height: 50)
                .overlay(
                    Text(suggestion.name.prefix(1))
                        .font(.title3)
                        .fontWeight(.semibold)
                        .foregroundColor(.purple)
                )
            
            // Name and Info
            VStack(alignment: .leading, spacing: 4) {
                Text(suggestion.name)
                    .font(.headline)
                
                if !suggestion.sharedInterests.isEmpty {
                    Text("\(suggestion.mutualConnections) mutual connections")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    // Interest tags
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 4) {
                            ForEach(suggestion.sharedInterests.prefix(3), id: \.self) { interest in
                                Text(interest)
                                    .font(.caption)
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 4)
                                    .background(Color.purple.opacity(0.1))
                                    .foregroundColor(.purple)
                                    .cornerRadius(8)
                            }
                        }
                    }
                }
            }
            
            Spacer()
            
            // Add Button
            Button {
                showingRequestSent = true
            } label: {
                Image(systemName: "person.badge.plus")
                    .font(.title3)
                    .foregroundColor(.purple)
                    .padding(8)
            }
        }
        .padding(.vertical, 8)
        .alert("Request Sent", isPresented: $showingRequestSent) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("Friend request sent to \(suggestion.name)")
        }
    }
}

#Preview {
    List {
        SuggestedConnectionRowView(
            suggestion: SuggestedConnection(
                name: "Jordan Taylor",
                school: "Stanford",
                mutualConnections: 5,
                sharedInterests: ["Tech", "Food", "Sports"]
            )
        )
    }
}


