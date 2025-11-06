//
//  GoogleCalendarManager.swift
//  Calign
//
//  Google Calendar API Integration Manager
//

import Foundation
import SwiftData
import UIKit

// MARK: - Google Calendar API Models
struct GoogleCalendarEvent: Codable {
    let id: String
    let summary: String?
    let description: String?
    let location: String?
    let start: GoogleEventDateTime
    let end: GoogleEventDateTime
}

struct GoogleEventDateTime: Codable {
    let dateTime: String?
    let date: String?
    let timeZone: String?
}

struct GoogleCalendarListResponse: Codable {
    let items: [GoogleCalendar]
}

struct GoogleCalendar: Codable {
    let id: String
    let summary: String?
    let description: String?
    let primary: Bool?
}

struct GoogleEventListResponse: Codable {
    let items: [GoogleCalendarEvent]
}

// MARK: - Google Calendar Manager
class GoogleCalendarManager: NSObject, ObservableObject {
    static let shared = GoogleCalendarManager()
    
    // MARK: - Published Properties
    @Published var isAuthenticated = false
    @Published var accessToken: String?
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    // MARK: - Configuration
    private let clientId = "YOUR_CLIENT_ID.apps.googleusercontent.com"
    private let redirectUri = "YOUR_BUNDLE_ID:/oauth/callback"
    
    // API Endpoints
    private let tokenUrl = "https://oauth2.googleapis.com/token"
    private let calendarListUrl = "https://www.googleapis.com/calendar/v3/users/me/calendarList"
    private let eventsUrl = "https://www.googleapis.com/calendar/v3/calendars/primary/events"
    
    // MARK: - OAuth Scopes
    let requiredScopes = [
        "https://www.googleapis.com/auth/calendar.readonly",
        "https://www.googleapis.com/auth/calendar.events"
    ]
    
    private override init() {
        super.init()
        checkExistingAuth()
    }
    
    // MARK: - Authentication Methods
    
    /// Check if user is already authenticated
    private func checkExistingAuth() {
        // Check for stored access token
        if let token = UserDefaults.standard.string(forKey: "google_access_token"),
           let expiry = UserDefaults.standard.object(forKey: "google_token_expiry") as? Date,
           expiry > Date() {
            self.accessToken = token
            self.isAuthenticated = true
        }
    }
    
    /// Start Google OAuth flow
    func signIn() {
        guard !isAuthenticated else {
            print("Already authenticated")
            return
        }
        
        // Build OAuth URL
        let authURL = buildAuthURL()
        
        // Present authentication view
        // Note: This is a simplified version. In production, use ASWebAuthenticationSession
        if let url = URL(string: authURL) {
            // Open in Safari or ASWebAuthenticationSession
            UIApplication.shared.open(url)
        }
    }
    
    /// Build OAuth authorization URL
    private func buildAuthURL() -> String {
        let scopes = requiredScopes.joined(separator: " ")
        let encodedScopes = scopes.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
        
        return "https://accounts.google.com/o/oauth2/v2/auth?" +
            "client_id=\(clientId)&" +
            "redirect_uri=\(redirectUri.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? "")&" +
            "response_type=code&" +
            "scope=\(encodedScopes)&" +
            "access_type=offline&" +
            "prompt=consent"
    }
    
    /// Handle OAuth callback
    func handleCallback(url: URL) {
        guard let components = URLComponents(url: url, resolvingAgainstBaseURL: false),
              let queryItems = components.queryItems else {
            errorMessage = "Invalid callback URL"
            return
        }
        
        guard let authCode = queryItems.first(where: { $0.name == "code" })?.value else {
            errorMessage = "No authorization code received"
            return
        }
        
        // Exchange authorization code for tokens
        exchangeCodeForTokens(code: authCode)
    }
    
    /// Exchange authorization code for access and refresh tokens
    private func exchangeCodeForTokens(code: String) {
        isLoading = true
        
        var request = URLRequest(url: URL(string: tokenUrl)!)
        request.httpMethod = "POST"
        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
        
        let body = "code=\(code)&" +
            "client_id=\(clientId)&" +
            "client_secret=YOUR_CLIENT_SECRET&" +
            "redirect_uri=\(redirectUri)&" +
            "grant_type=authorization_code"
        
        request.httpBody = body.data(using: .utf8)
        
        URLSession.shared.dataTask(with: request) { [weak self] data, response, error in
            DispatchQueue.main.async {
                self?.isLoading = false
                
                guard let data = data,
                      let tokenResponse = try? JSONDecoder().decode(TokenResponse.self, from: data) else {
                    self?.errorMessage = "Failed to parse token response"
                    return
                }
                
                // Store tokens
                self?.accessToken = tokenResponse.access_token
                self?.storeTokens(tokenResponse)
                self?.isAuthenticated = true
            }
        }.resume()
    }
    
    private struct TokenResponse: Codable {
        let access_token: String
        let refresh_token: String
        let expires_in: Int
    }
    
    /// Store tokens securely
    private func storeTokens(_ response: TokenResponse) {
        UserDefaults.standard.set(response.access_token, forKey: "google_access_token")
        UserDefaults.standard.set(response.refresh_token, forKey: "google_refresh_token")
        
        let expiryDate = Date().addingTimeInterval(TimeInterval(response.expires_in))
        UserDefaults.standard.set(expiryDate, forKey: "google_token_expiry")
    }
    
    /// Sign out
    func signOut() {
        accessToken = nil
        isAuthenticated = false
        
        UserDefaults.standard.removeObject(forKey: "google_access_token")
        UserDefaults.standard.removeObject(forKey: "google_refresh_token")
        UserDefaults.standard.removeObject(forKey: "google_token_expiry")
    }
    
    // MARK: - API Methods
    
    /// Fetch calendars
    func fetchCalendars(completion: @escaping (Result<[GoogleCalendar], Error>) -> Void) {
        guard let token = accessToken else {
            completion(.failure(NSError(domain: "Auth", code: 401, userInfo: [NSLocalizedDescriptionKey: "Not authenticated"])))
            return
        }
        
        var request = URLRequest(url: URL(string: calendarListUrl)!)
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        
        URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let data = data else {
                completion(.failure(NSError(domain: "API", code: -1, userInfo: [NSLocalizedDescriptionKey: "No data"])))
                return
            }
            
            do {
                let response = try JSONDecoder().decode(GoogleCalendarListResponse.self, from: data)
                completion(.success(response.items))
            } catch {
                completion(.failure(error))
            }
        }.resume()
    }
    
    /// Fetch events for a specific time range
    func fetchEvents(startDate: Date, endDate: Date, completion: @escaping (Result<[GoogleCalendarEvent], Error>) -> Void) {
        guard let token = accessToken else {
            completion(.failure(NSError(domain: "Auth", code: 401, userInfo: [NSLocalizedDescriptionKey: "Not authenticated"])))
            return
        }
        
        let formatter = ISO8601DateFormatter()
        let startStr = formatter.string(from: startDate)
        let endStr = formatter.string(from: endDate)
        
        guard let url = URL(string: "\(eventsUrl)?timeMin=\(startStr)&timeMax=\(endStr)&singleEvents=true&orderBy=startTime") else {
            completion(.failure(NSError(domain: "URL", code: -1, userInfo: [NSLocalizedDescriptionKey: "Invalid URL"])))
            return
        }
        
        var request = URLRequest(url: url)
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        
        URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let data = data else {
                completion(.failure(NSError(domain: "API", code: -1, userInfo: [NSLocalizedDescriptionKey: "No data"])))
                return
            }
            
            do {
                let response = try JSONDecoder().decode(GoogleEventListResponse.self, from: data)
                completion(.success(response.items))
            } catch {
                completion(.failure(error))
            }
        }.resume()
    }
    
    /// Sync Google Calendar events to app's CalendarEvent model
    func syncEvents(startDate: Date, endDate: Date, completion: @escaping (Result<[CalendarEvent], Error>) -> Void) {
        fetchEvents(startDate: startDate, endDate: endDate) { [weak self] result in
            switch result {
            case .success(let googleEvents):
                // Convert Google events to CalendarEvent
                let dateFormatter = DateFormatter()
                dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ssZ"
                
                var syncedEvents: [CalendarEvent] = []
                for googleEvent in googleEvents {
                    // Parse date
                    let eventDate: Date
                    if let dateTime = googleEvent.start.dateTime {
                        let isoFormatter = ISO8601DateFormatter()
                        eventDate = isoFormatter.date(from: dateTime) ?? Date()
                    } else if let date = googleEvent.start.date {
                        let simpleFormatter = DateFormatter()
                        simpleFormatter.dateFormat = "yyyy-MM-dd"
                        eventDate = simpleFormatter.date(from: date) ?? Date()
                    } else {
                        continue
                    }
                    
                    // Create CalendarEvent
                    let event = CalendarEvent(
                        title: googleEvent.summary ?? "Untitled Event",
                        date: eventDate,
                        timeSlot: self?.formatTime(from: googleEvent.start, to: googleEvent.end) ?? "All Day",
                        type: "event",
                        color: "blue",
                        location: googleEvent.location,
                        notes: googleEvent.description
                    )
                    
                    syncedEvents.append(event)
                }
                
                completion(.success(syncedEvents))
                
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
    
    private func formatTime(from start: GoogleEventDateTime, to end: GoogleEventDateTime) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "h:mm a"
        
        if let startTime = start.dateTime {
            let dateFormatter = ISO8601DateFormatter()
            if let startDate = dateFormatter.date(from: startTime) {
                return formatter.string(from: startDate)
            }
        }
        
        return "All Day"
    }
}

