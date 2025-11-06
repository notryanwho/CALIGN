//
//  AddFriendView.swift
//
//

import SwiftUI

struct AddFriendView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    
    @State private var searchText = ""
    @State private var showingRequestSent = false
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                // Search Bar
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.gray)
                    TextField("Search by name or school", text: $searchText)
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(10)
                .padding(.horizontal)
                .padding(.top)
                
                // Quick Add Options
                VStack(alignment: .leading, spacing: 12) {
                    Text("Add Friends Quickly")
                        .font(.headline)
                        .padding(.horizontal)
                    
                    quickAddButton(
                        icon: "contacts",
                        title: "From Contacts",
                        subtitle: "Connect with people you know"
                    )
                    
                    quickAddButton(
                        icon: "qrcode",
                        title: "Scan QR Code",
                        subtitle: "Add friends nearby"
                    )
                    
                    quickAddButton(
                        icon: "person.3.sequence",
                        title: "From School",
                        subtitle: "Find classmates in your school"
                    )
                }
                
                Spacer()
            }
            .navigationTitle("Add Friends")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
        }
    }
    
    private func quickAddButton(icon: String, title: String, subtitle: String) -> some View {
        Button {
            showingRequestSent = true
        } label: {
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .font(.title2)
                    .foregroundColor(.blue)
                    .frame(width: 40)
                
                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.body)
                        .foregroundColor(.primary)
                    Text(subtitle)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .foregroundColor(.gray)
            }
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(12)
        }
        .buttonStyle(.plain)
        .padding(.horizontal)
        .alert("Feature Coming Soon", isPresented: $showingRequestSent) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("This feature will be available soon!")
        }
    }
}

#Preview {
    AddFriendView()
}






