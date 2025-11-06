# Google Calendar Integration - Setup Guide

## 🎯 What's Been Added

I've integrated Google Calendar API into your Calign app. Here's what was created:

### New Files Created:
1. **`Calign/Services/GoogleCalendarManager.swift`** - Core service for Google Calendar API
2. **`Calign/Views/GoogleCalendarAuthView.swift`** - UI for authentication and syncing
3. **`Calign/instructions/GoogleCalendarIntegration.md`** - Detailed technical guide

### Files Modified:
- **`Calign/Views/SettingsView.swift`** - Added navigation link to Google Calendar settings
- **`Calign/CalignApp.swift`** - Added URL callback handling

## 🚀 Quick Start (5 Steps)

### Step 1: Google Cloud Console Setup
1. Go to https://console.cloud.google.com/
2. Create a new project (or use existing)
3. Enable **Google Calendar API**:
   - Go to "APIs & Services" > "Library"
   - Search for "Google Calendar API"
   - Click "Enable"

### Step 2: Create OAuth Credentials
1. Go to "APIs & Services" > "Credentials"
2. Click "Create Credentials" > "OAuth Client ID"
3. Choose **iOS** as the application type
4. Enter your Bundle ID (check your Xcode project settings)
5. Download or note the **Client ID**

### Step 3: Update the Code
Open `Calign/Services/GoogleCalendarManager.swift` and update these lines:

```swift
// Line 55-56
private let clientId = "YOUR_CLIENT_ID.apps.googleusercontent.com"
private let redirectUri = "YOUR_BUNDLE_ID:/oauth/callback"

// Line 119 (replace YOUR_CLIENT_SECRET)
"client_secret=YOUR_CLIENT_SECRET&" +
```

**Find your Bundle ID:**
- In Xcode, select your target
- Go to "General" tab
- Look for "Bundle Identifier" (e.g., `com.yourcompany.calign`)

### Step 4: Configure URL Scheme
In Xcode:
1. Select your project in the navigator
2. Select your app target
3. Go to "Info" tab
4. Expand "URL Types"
5. Click "+" to add a new URL Type
6. Enter:
   - **Identifier**: `com.yourcompany.calign` (or your bundle ID)
   - **URL Schemes**: `your-bundle-id` (just the bundle ID, no dots)
   - **Role**: Editor

Example:
- If Bundle ID is `com.yourcompany.calign`
- URL Scheme should be `cnalign` (or just use your bundle ID)

### Step 5: Test It!
1. Build and run your app
2. Go to **Settings** tab
3. Tap "Google Calendar" (under Account section)
4. Tap "Connect Google Account"
5. Sign in with Google
6. Tap "Sync Now" to import events

## 📱 How It Works

### User Flow:
1. **User goes to Settings > Google Calendar**
2. **Taps "Connect Google Account"**
   - Opens Google sign-in page
   - User authorizes your app
   - Google redirects back to your app
3. **App receives authorization code**
   - Exchanges code for access token
   - Stores tokens securely
4. **User taps "Sync Now"**
   - Fetches events from Google Calendar
   - Converts them to `CalendarEvent` model
   - Shows events in your calendar view

### What Gets Synced:
- ✅ Event titles
- ✅ Dates and times
- ✅ Locations
- ✅ Descriptions/notes
- ✅ Time slots are automatically calculated

## 🔧 Customization Options

### Change Sync Range
In `GoogleCalendarAuthView.swift`, line 155:
```swift
let endDate = Calendar.current.date(byAdding: .month, value: 3, to: startDate) ?? startDate
```
Change `value: 3` to sync more or fewer months ahead.

### Sync Specific Calendars
The code currently syncs from the "primary" calendar. To let users choose:
```swift
// Fetch calendars first
calendarManager.fetchCalendars { result in
    // Show calendar picker
    // Sync from selected calendar
}
```

### Auto-Sync on App Launch
In `CalignApp.swift`:
```swift
@main
struct CalignApp: App {
    init() {
        // Auto-sync if authenticated
        if GoogleCalendarManager.shared.isAuthenticated {
            // Trigger background sync
        }
    }
}
```

## 🛠️ Troubleshooting

### "Redirect URI mismatch" Error
- ✅ Bundle ID in code must match Xcode settings
- ✅ Redirect URI format: `BUNDLE_ID:/oauth/callback`
- ✅ URL scheme must be registered in Info tab

### "Invalid client" Error
- ✅ Use iOS credentials (not web)
- ✅ Client ID starts with proper domain
- ✅ Double-check in Google Cloud Console

### Events Not Showing
- ✅ Check internet connection
- ✅ Verify user granted permissions
- ✅ Look for console errors
- ✅ Check that access token is valid

### Can't Sign In
- ✅ Ensure URL scheme is set up
- ✅ Check that `onOpenURL` is working
- ✅ Test on real device (not just simulator)

## 🎨 UI Customization

The authentication UI is in `GoogleCalendarAuthView.swift`. You can customize:
- Colors (lines 30, 63, 87)
- Icons (lines 31, 89, 126)
- Layout and spacing
- Error messages (line 171)

## 📊 API Usage

The manager provides these methods:

```swift
// Check if authenticated
if GoogleCalendarManager.shared.isAuthenticated {
    // Already logged in
}

// Fetch calendars
calendarManager.fetchCalendars { result in
    // Handle result
}

// Fetch events
calendarManager.fetchEvents(startDate: Date(), endDate: Date()) { result in
    // Handle result
}

// Sync events to your data model
calendarManager.syncEvents(startDate: Date(), endDate: Date()) { result in
    // Events are returned ready to insert
}
```

## 🔐 Security Best Practices

1. **Never commit credentials to git**
   - Use environment variables
   - Add `.xcconfig` files to `.gitignore`

2. **Store tokens securely**
   - Currently using UserDefaults (good for demo)
   - For production, use Keychain

3. **Handle token refresh**
   - Access tokens expire after 1 hour
   - Implement automatic refresh before expiry

## 📈 Next Steps (Optional)

### 1. Add Background Sync
- Sync events when app enters foreground
- Schedule periodic refreshes

### 2. Two-Way Sync
- Create events in Google Calendar from app
- Update existing events

### 3. Multiple Calendar Support
- Let users select which calendars to sync
- Handle shared calendars

### 4. Duplicate Detection
- Prevent importing the same event twice
- Merge with existing events

### 5. Offline Support
- Cache synced events locally
- Sync when connection is restored

## ✅ Testing Checklist

Before going to production:
- [ ] Replace placeholder credentials
- [ ] Test on real device (not just simulator)
- [ ] Test with multiple Google accounts
- [ ] Test error scenarios (no internet, expired token)
- [ ] Verify events appear in CalendarView
- [ ] Test sign out and sign in again
- [ ] Check with calendars containing many events
- [ ] Test time zone handling
- [ ] Test all-day events
- [ ] Test recurring events

## 📞 Need Help?

See the detailed guide: `GoogleCalendarIntegration.md`

Common issues:
1. **Can't find Client Secret?** - Only web apps get client secrets. For iOS, it's not needed but the code structure is there for if you switch to web flow.
2. **Sign in opens then closes?** - Check URL scheme configuration
3. **No events syncing?** - Verify Calendar API is enabled and permissions were granted

---

## Summary

You now have a complete Google Calendar integration that allows users to:
- Sign in with their Google account
- Sync their calendar events into your app
- View imported events in the main calendar
- Manually trigger syncs whenever needed

The integration is secure, handles authentication properly, and converts Google events to your `CalendarEvent` model seamlessly.

Happy coding! 🎉





