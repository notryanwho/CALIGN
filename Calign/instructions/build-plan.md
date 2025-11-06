# Calign - Build Plan and Design Documentation

## Overview
This document outlines the design plan for Calign, a college student calendar alignment app.

---

## B-001: Plan and Design Everything

### 1. App's Main Goals (from Section 2)

1. **View Friends' Calendars**: Allow users to see their close friends' Google Calendar or calendar schedules
2. **Request Availability**: Request and coordinate open times for scheduling activities like meals, social events, parties, and professional events
3. **Event Recommendations**: Suggest events relevant to the user's school, profession, and interests that they can attend during free time

---

### 2. Screen Design Plans (from Section 5)

#### S-001: Main Friends Page
**Purpose**: Display list of friends with calendar access and suggested connections

**Layout**:
- Header: "My Friends" title
- Scrollable list of friend cards showing:
  - Profile picture (circular)
  - Name
  - Status indicator (free now, busy, online)
  - Tap to view their calendar
- Divider line
- "Suggested Connections" section:
  - List of people to invite
  - Add friend button
- Bottom navigation tabs

**Navigation**: 
- Tap friend → Opens their calendar view
- Tap "Add" → Opens friend request screen

---

#### S-002: Events Recommendation Page
**Purpose**: Show personalized event suggestions based on interests and free time slots

**Layout**:
- Header: "Events for You" with filter button
- Today/This Week segment tabs
- List of event cards showing:
  - Event name
  - Type icon (social/professional/club/restaurant)
  - Time slot ("Free at 3pm-5pm")
  - Brief description
  - Friend attendance count ("5 friends going")
- "See More" button at bottom

**Navigation**:
- Tap event → Opens event details (S-005)

---

#### S-003: Profile Page
**Purpose**: Display and edit user information

**Layout**:
- Profile photo (large, top center)
- Name and school
- Edit button (top right)
- Sections:
  - "My Calendar" - Google Calendar connection status
  - "My Interests" - Tags/badges
  - "School" - Year, major
  - "Clubs" - List of joined clubs
  - Settings button at bottom

**Navigation**:
- Edit button → Opens edit screen
- Calendar → Shows full calendar

---

#### S-004: Alerts Page
**Purpose**: Show notifications and reminders

**Layout**:
- Header: "Notifications" with clear all button
- Tabs: "All" | "Events" | "Messages" | "Friend Requests"
- List of notification cards:
  - Icon indicating type
  - Title and brief message
  - Timestamp
  - Action button (if applicable)

**Navigation**:
- Tap notification → Opens related screen
- Swipe to dismiss

---

#### S-005: Event Details Page
**Purpose**: Full information about a single event

**Layout**:
- Event image/banner
- Event name (large)
- Type badge
- Date and time
- Location (with map preview)
- Description text
- "Who's Going" section with avatars
- RSVP buttons (Going / Interested / Can't Go)
- "Add to Calendar" button
- Host info

**Navigation**:
- Tap host → Opens profile
- Tap location → Opens map
- RSVP → Updates status

---

#### S-006: Friends List & Requests
**Purpose**: Manage connections and requests

**Layout**:
- Tabs: "My Friends" | "Requests" | "Find Friends"
- Friends section:
  - Search bar
  - List of friends with remove option
- Requests section:
  - List of pending requests with Accept/Decline
- Find Friends section:
  - Search by name or school

**Navigation**:
- Tap friend → Opens their profile/calendar

---

#### S-007: Messaging Screen
**Purpose**: Chat and communicate with friends

**Layout**:
- Conversation list view:
  - Profile pic, name, last message preview
  - Timestamp
  - Unread indicator
- Message detail view:
  - Message bubbles
  - Text input at bottom
  - Attachment options
  - Schedule sharing button

**Navigation**:
- Tap conversation → Opens chat details

---

#### S-008: Calendar View
**Purpose**: Display full schedule with classes and events

**Layout**:
- Month/week/day view toggle
- Calendar grid showing:
  - Classes (color coded)
  - Events
  - Free time slots (highlighted)
- Legend at bottom
- Add event button

**Navigation**:
- Tap time slot → Add event
- Tap event → Event details

---

#### S-009: Interests/Preferences Setup
**Purpose**: Set or edit user interests

**Layout**:
- Page title: "Your Interests"
- Category sections:
  - Professional (tech, finance, etc.)
  - Social (parties, food, etc.)
  - Clubs
- Selectable tag buttons for each interest
- Save button

**Navigation**:
- From Profile → Edit interests

---

#### S-010: Club Directory
**Purpose**: Browse campus clubs and organizations

**Layout**:
- Search bar
- Filter options (category, status)
- List of club cards showing:
  - Logo/icon
  - Name and description
  - Member count
  - Join/Follow button

**Navigation**:
- Tap club → Club detail page
- Tap join → Adds to profile

---

#### S-011: Search Screen
**Purpose**: Find people, events, and clubs

**Layout**:
- Large search bar at top
- Suggested searches
- Recent searches
- Results organized by:
  - People
  - Events
  - Clubs
  - Courses

**Navigation**:
- Tap result → Opens relevant detail page

---

#### S-012: Settings Screen
**Purpose**: App configuration and privacy

**Layout**:
- Account section:
  - Edit profile
  - Change password
  - Connected accounts
- Privacy section:
  - Profile visibility
  - Calendar sharing
  - Blocked users
- Notifications section:
  - Toggle switches for different types
- About section:
  - Version info
  - Help
  - Logout button

**Navigation**:
- All options navigate to specific settings screens

---

#### S-013: Onboarding Flow
**Purpose**: Welcome new users and collect initial information

**Layout** (Multi-step wizard):
1. Welcome screen with app logo
2. Connect Google Calendar
3. Select school and year
4. Select interests (tag-based)
5. Add friends (optional)
6. Enable notifications

**Navigation**:
- Next button on each step
- Skip option for optional steps

---

#### S-014: Help & Support
**Purpose**: Provide assistance and resources

**Layout**:
- Searchable FAQ section
- Common topics:
  - How to add friends
  - How to sync calendar
  - Privacy settings
  - Troubleshooting
- Contact support button
- Report a problem button
- Tutorial link

**Navigation**:
- Tap topic → Detailed help page

---

### 3. Design System

#### Colors
- **Primary Color**: Vibrant blue (#007AFF or system blue) - represents trust and academic
- **Secondary Color**: Calming green (#34C759) - for "available" or "free time" states
- **Accent Color**: Warm orange (#FF9500) - for events and highlights
- **Background**: System background (supports light/dark mode)
- **Text**: System primary/secondary text (high contrast for accessibility)
- **Status Colors**: 
  - Free/Busy: Green/Red
  - Online/Offline: Blue/Gray

#### Typography
- **Headings**: SF Pro Display, Bold, Size: 28pt (main titles), 22pt (section headers)
- **Body Text**: SF Pro Text, Regular, Size: 17pt (primary), 15pt (secondary)
- **Buttons**: SF Pro Text, Semibold, Size: 17pt
- **Labels**: SF Pro Text, Medium, Size: 13pt

#### Button Styles
- **Primary Button**: 
  - Blue background, white text
  - Height: 50pt
  - Corner radius: 12pt
  - Padding: horizontal 20pt
- **Secondary Button**: 
  - White background, blue text, blue border
  - Height: 44pt
  - Corner radius: 10pt
- **Icon Buttons**: 
  - Circular, 44x44pt touch target
  - System icons

#### Spacing
- **Section Padding**: 16pt vertical, 20pt horizontal
- **Card Padding**: 16pt all around
- **Item Spacing**: 12pt vertical, 8pt horizontal
- **Large Spacing**: 32pt for major sections

#### Accessible Design
- **Touch Targets**: Minimum 44x44pt (Apple HIG standard)
- **Contrast**: All text meets WCAG AA standards (4.5:1 for normal text)
- **Dynamic Type**: Support for larger text sizes
- **VoiceOver**: All interactive elements labeled
- **Color Blind Friendly**: Icons + colors, not color alone
- **Feedback**: Haptic feedback for button presses

#### Icons (SF Symbols)
- Friends: `person.2.fill`
- Calendar: `calendar`
- Events: `star.fill`
- Notifications: `bell.fill`
- Profile: `person.circle.fill`
- Chat: `message.fill`
- Search: `magnifyingglass`
- Add: `plus.circle.fill`
- Settings: `gearshape.fill`

---

### 4. User Flow Diagrams

#### Primary User Journey:
1. **First Launch**: S-013 (Onboarding) → S-001 (Main Friends)
2. **Viewing Friends**: S-001 (Friends List) → Tap friend → S-008 (Calendar View)
3. **Finding Events**: S-002 (Events) → Tap event → S-005 (Details) → RSVP
4. **Messaging**: S-001 → Tap message icon → S-007 (Chat)
5. **Profile Management**: S-001 → Profile tab → S-003 (Profile) → Edit

#### Secondary Flows:
- **Invite Friends**: S-001 → Add button → Search → S-006 (Find Friends)
- **Update Interests**: S-003 (Profile) → Edit → S-009 (Interests)
- **Discover Clubs**: S-002 (Events) → Clubs section → S-010 (Directory)
- **Respond to Alerts**: S-004 (Notifications) → Tap notification → Relevant screen

---

### 5. Accessibility Checklist

- ✅ Large touch targets (44x44pt minimum)
- ✅ High contrast text and backgrounds
- ✅ Support for Dynamic Type (text scaling)
- ✅ VoiceOver labels on all interactive elements
- ✅ Color blindness considerations (icons + color)
- ✅ Haptic feedback for interactions
- ✅ Clear visual hierarchy
- ✅ Simple, intuitive navigation
- ✅ Error messages in plain language
- ✅ Loading states for all async operations

---

### 6. Next Steps

After completing B-001:
- Begin B-003: Main Friends Page (S-001)
- Set up navigation structure
- Create basic data models
- Begin implementing core screens


