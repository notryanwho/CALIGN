# Google Calendar API Integration Guide

This guide explains how to integrate Google Calendar API into your Calign iOS app so users can connect their Google accounts and sync calendar events.

## Overview

The integration includes:
1. **Google OAuth 2.0 Authentication** - Secure login with Google account
2. **Calendar Event Syncing** - Import events from Google Calendar
3. **Refresh Token Management** - Keep users logged in
4. **Event Conversion** - Convert Google events to app's CalendarEvent model

## Setup Steps

### 1. Google Cloud Console Setup

#### Step 1.1: Create a Project
1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Create a new project or select existing one
3. Name it (e.g., "Calign Calendar Integration")

#### Step 1.2: Enable Google Calendar API
1. Go to **APIs & Services** > **Library**
2. Search for "Google Calendar API"
3. Click **Enable**

#### Step 1.3: Create OAuth Credentials
1. Go to **APIs & Services** > **Credentials**
2. Click **Create Credentials** > **OAuth Client ID**
3. Select **iOS** as application type
4. Enter your app's Bundle ID (e.g., `com.yourcompany.calign`)
5. Click **Create**
6. Save the **Client ID** and **Client Secret**

### 2. Configure Your iOS App

#### Step 2.1: Update Info.plist or URL Scheme
Add URL scheme to handle OAuth callbacks:

1. Open `Calign/Calign.entitlements` or create in Xcode
2. Add URL scheme capability:
```xml
<key>CFBundleURLTypes</key>
<array>
    <dict>
        <key>CFBundleTypeRole</key>
        <string>Editor</string>
        <key>CFBundleURLSchemes</key>
        <array>
            <string>YOUR_BUNDLE_ID</string>
        </array>
    </dict>
</array>
```

#### Step 2.2: Update GoogleCalendarManager.swift

Open `Calign/Services/GoogleCalendarManager.swift` and update:

```swift
// Line 55-56 - Replace with your credentials
private let clientId = "YOUR_CLIENT_ID.apps.googleusercontent.com"
private let redirectUri = "YOUR_BUNDLE_ID:/oauth/callback"

// Line 119 - Update with your client secret
"client_secret=YOUR_CLIENT_SECRET&" +
```

### 3. Handle OAuth Callbacks

Add to your `CalignApp.swift`:

```swift
import UIKit

@main
struct CalignApp: App {
    // ... existing code ...
    
    init() {
        // Register for URL schemes
        if let urlScheme = Bundle.main.object(forInfoDictionaryKey: "CFBundleURLTypes") as? [[String: Any]],
           let scheme = urlScheme.first?["CFBundleURLSchemes"] as? [String],
           let bundleId = scheme.first {
            // Handle OAuth callbacks
        }
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(sharedModelContainer)
        .onOpenURL { url in
            GoogleCalendarManager.shared.handleCallback(url: url)
        }
    }
}
```

### 4. Add Network Permissions

Add to `Info.plist`:
```xml
<key>NSAppTransportSecurity</key>
<dict>
    <key>NSAllowsArbitraryLoads</key>
    <false/>
</dict>
```

## How It Works

### Authentication Flow

1. **User Taps "Connect Google Account"**
   - Opens Google OAuth page in browser or WebView
   - User signs in and authorizes permissions
   - Google redirects back to app with authorization code

2. **App Receives Callback**
   - Exchanges authorization code for access token
   - Stores tokens securely in UserDefaults
   - Sets `isAuthenticated = true`

3. **Staying Authenticated**
   - Access tokens expire after 1 hour
   - Refresh token is used to get new access tokens
   - User stays signed in until they disconnect

### Syncing Events

```swift
// In GoogleCalendarAuthView.swift

calendarManager.syncEvents(
    startDate: Date(),
    endDate: Calendar.current.date(byAdding: .month, value: 3, to: Date()) ?? Date(),
    into: modelContext
) { result in
    switch result {
    case .success(let count):
        print("Synced \(count) events")
    case .failure(let error):
        print("Error: \(error)")
    }
}
```

### API Methods Available

#### Fetch Calendars
```swift
calendarManager.fetchCalendars { result in
    switch result {
    case .success(let calendars):
        // calendars: [GoogleCalendar]
    case .failure(let error):
        // Handle error
    }
}
```

#### Fetch Events
```swift
calendarManager.fetchEvents(startDate: Date(), endDate: Date()) { result in
    switch result {
    case .success(let events):
        // events: [GoogleCalendarEvent]
    case .failure(let error):
        // Handle error
    }
}
```

#### Sync to App
```swift
calendarManager.syncEvents(
    startDate: startDate,
    endDate: endDate,
    into: modelContext
) { result in
    // Syncs Google events into SwiftData model
}
```

## Using Authentication Session (Advanced)

For better UX, use `ASWebAuthenticationSession`:

```swift
import AuthenticationServices

func signInWithWebView() {
    let authURL = buildAuthURL()
    
    let session = ASWebAuthenticationSession(
        url: URL(string: authURL)!,
        callbackURLScheme: "YOUR_BUNDLE_ID"
    ) { [weak self] callbackURL, error in
        guard let callbackURL = callbackURL,
              error == nil else {
            return
        }
        
        self?.handleCallback(url: callbackURL)
    }
    
    session.presentationContextProvider = self
    session.start()
}
```

## Security Considerations

1. **Never commit credentials to git**
   - Use environment variables or config files
   - Add `.xcconfig` files to `.gitignore`

2. **Store tokens securely**
   - Consider using Keychain instead of UserDefaults
   - Implement token refresh logic

3. **Handle errors gracefully**
   - Network failures
   - Invalid tokens
   - User cancels authentication

## Testing

1. **Test Authentication**
   - Sign in flow
   - Sign out flow
   - Token refresh

2. **Test Syncing**
   - Empty calendar
   - Single event
   - Multiple events
   - Recurring events
   - All-day events

3. **Test Error Cases**
   - No internet connection
   - Expired tokens
   - Invalid permissions

## Troubleshooting

### "Redirect URI mismatch"
- Ensure bundle ID in Google Console matches your app's
- Check redirect URI format: `BUNDLE_ID:/oauth/callback`

### "Invalid client ID"
- Double-check Client ID in GoogleCloudConsole
- Ensure it's for iOS (not web)

### "Access denied"
- User needs to grant permissions in OAuth consent screen
- Check scopes are correctly requested

### "Network error"
- Ensure Info.plist has proper permissions
- Check iOS device/simulator has internet

## Production Checklist

- [ ] Replace placeholder credentials with real ones
- [ ] Add URL scheme handling in app delegate
- [ ] Implement token refresh logic
- [ ] Add error handling for all API calls
- [ ] Add loading states for better UX
- [ ] Test on real device (not just simulator)
- [ ] Add analytics for sync events
- [ ] Implement sync scheduling (background)
- [ ] Add user education (permissions explained)
- [ ] Test with low network conditions

## Next Steps

1. **Auto-sync**
   - Sync calendar on app launch
   - Background refresh

2. **Bidirectional Sync**
   - Create events in Google Calendar
   - Update existing events

3. **Multiple Calendars**
   - Let users select which calendars to sync
   - Support shared calendars

4. **Smart Merging**
   - Detect duplicate events
   - Merge with existing CalendarEvents

5. **Offline Support**
   - Cache synced events
   - Sync when connection returns





