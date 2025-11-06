Prompt You are an experienced iOS app developer who explains things in grade 5 level english without technical jargon
Create a simple, step-by-step REQUIREMENTS DOCUMENT for an iOS app idea using Swift, SwiftUI, and Xcode.


The goal is for this document to:
1. Be easy to understand for someone who codes for fun.
2. Use plain language, not technical jargon.
3. Number each item clearly so I can refer to them later when asking you to implement in Cursor.


## Sections to include (in order):


1. **App Overview**  
   - A short paragraph explaining what the app does and who it’s for.
I want to make an app that’s used amongst college students to see their friend’s google calendars. They are able to align their free times for whatever activity that may be: food, social events, parties, professional events, etc. I also want there to be a feature where events are recommended for corresponding interest by user. Whether that’d be professional interests, social events, or restraunts that the user is interested in. 


2. **Main Goals**  
   - A short numbered list of the main things the app should achieve.
- The app should achieve being able to see a list of your close friend’s list’s google calendar/calendar
- Request open times/availability to schedule an activity 
- Suggestion/provide users with events in their school/proffesion that they can attend in their free time

3. **User Stories** (US-001, US-002, …)  
   - Write short “As a user, I want to … so that …” sentences for each thing the user should be able to do.
US-001 As a user I want to enhance my college experience by filling out my day with as many social activities/professional activities  as possible and see when my friends are free so that I can make the most of my time in college and live that college experience.
US-002 As a user, I want to decline or remove friends so I can control my friend list.
US-003 As a user, I want to set reminders for events so I never miss them.
US-004 As a user, I want to leave feedback on events so the app can suggest better ones for me.
 

4. **Features** (F-001, F-002, …)  

F-001: Calendar Management: Input class timetables, assignments, and deadlines for a school-based daily schedule. 
F-003: Shared Schedule: Share your calendar with friends, compare class timetables, and view free periods to coordinate plans. 
F-004: Event and Group Coordination: Organize events for clubs, teams, groups, or just friends; send invitations and updates easily. 
F-006: Chat and Direct Messaging: Communicate with friends through built-in chat, group discussions, and private messages. 
F-007: Social Media Integration: Link social accounts (Snapchat, Instagram, TikTok, Venmo) for added connectivity among peers. 
F-008: Notifications and Alerts: Get real-time notifications about assignments, schedule changes, events, and friend requests. 
F-009: Privacy Controls: Control visibility of schedule, tasks, and profile information within the school network and adjust social reach. 
F-010: Verification and Security: School-based account verification for access to chat and class directories; options for added account security. 
F-011: Mobile and Cross-Device Access: Available on both iOS and Android, with seamless sync and offline capabilities for accessing data anywhere. 
F-012: Dashboard and Insights: Activity dashboards with progress charts, completion rates, and scheduling analytics. 
F-013: Tagging and Search: Flexible search and tagging to organize notes, events, and documents by topic or priority. 
F-014: Automation and Workflow: Simple automation tools for repetitive updates, reminders, or syncing between platforms.
F-015 A section where events that correspond to users interests are recommended in times where the user has free time. For each: what it does, when it appears, and what should happen if something goes wrong.
F-016 A survey in the beginning asking for year, professional interest, list of friends, interests so that we can gauge what their interests are and recommend events that they will attend. 
F-017 List of friends where when I click on their name I can see their calendar so that the user can compare and identify free slots in their schedules 
F-018 If there is a problem (like no internet or connection fails), the user sees a message and can try again or see help



5. **Screens** (S-001, S-002, …)  
   - Numbered list of the screens/pages in the app.  
   - For each: what’s on the screen, and how you get there from another screen.
S-001 Main page that has the list of the users friends where if you press on any of the names it will take you to their google calendar. At the end of the friends list there is a second part where users are recommended people to invite. 
S-002 Events sections where the user is recommended events based off their interests for their free slots in the day 
S-003 Profile page consisting of your information: google calendar, interests, school, clubs, 
S-004 Alerts: notification page that pops up after clicking a little icon top right that notifies you about upcoming events, nudge you about hanging out with people, messages, friends requests, etc. 
S-005: Event Details Page
* Displays event name, type, date, time, location (with map), host/organizer details, event description, list of attendees, RSVP buttons, and an “add to calendar” option.
* Accessed by clicking on any event in the Events section or from event notifications.
S-006: Friends/Connections List & Requests
* Shows current friends and connection requests, with options to accept/decline, message, or view profile.
* Accessed from Main page or via Profile.
S-007: Messaging/Chat Screen
* Lists conversations and allows direct/group messaging, sending invites, and sharing schedules.
* Accessed by tapping a message icon in navigation or from Alerts or Profile.
S-008: Calendar View
* Displays a calendar with scheduled classes, events, deadlines, and free time slots.
* Accessed from Main page, Profile, or when adding an event or RSVP'ing.
S-009: Interest/Preferences Setup or Edit Screen
* Lets user choose and edit their interests, preferred event types, clubs, and campus organizations.
* Accessed from Profile during onboarding or profile editing.
S-010: Club and Organization Directory
* Shows registered university clubs and organizations, with join/follow/request buttons and info pages.
* Accessed from a button on Main or Events section.
S-011: Search and Explore
* Enables searching for people, events, clubs, and courses.
* Accessed from a search bar in header/navigation or via Events and Friends sections.
S-012: Settings
* Contains account settings, privacy controls, notification toggles, external account integrations, and logout option.
* Accessed from Profile or dedicated navigation/settings icon.
S-013: Onboarding/Welcome Flow
* Guides new users through account setup, connecting Google Calendar, interests, and inviting friends.
* Accessed only at first login or from Settings as a walkthrough/tutorial.
S-014: Help & Support
* FAQs, contact for assistance, report a problem, and app tutorials.
* Accessed from Settings or Profile.





6. **Data** (D-001, D-002, …)  
   - List any information the app needs to remember.  
   - Write it in plain English (e.g., “List of saved activities with name and date”).
App Data (D-001, D-002, …)
1. D-001: List of saved class schedules with class names, times, teachers, and locations. 
2. D-002: List of saved activities and events with name, date, time, and participants. 
3. D-003: List of saved assignments and tasks with due date, class, and description. 
4. D-004: User profile details (name, birthdate, grade, school, contact info, profile photo, social media links). 
5. D-005: List of friends and direct contacts in the same school or college network. 
6. D-006: Messages, chat history, and group conversations with classmates or friends. 
7. D-007: Calendar logs (past and upcoming events, reminders, and alerts for schedule changes). 
8. D-008: Contact book data (names, phone numbers, and verification metadata). 
9. D-009: Privacy and account settings (visibility, notification preferences, connected accounts). 
10. D-010: User verification records (school email or alternative verification logs). 
11. D-011: Posts to public boards or bulletins within the app community (content, date, author). 
12. D-012: Usage analytics (app activity, schedule changes, event interactions, dashboard insights). 
13. D-013: Any location data entered or inferred from schedules/events. 
Data Required for Event Recommendation Feature
1. D-014: List of all college events (name, type—social, professional, club, etc.—date, time, venue, host, description). 
2. D-015: User interests profile (preferred event types, clubs followed, social/academic/professional areas of interest). 
3. D-016: Past event engagement (events viewed, attended, RSVP’d, rated, and feedback left). 
4. D-017: Personalized recommendations generated for each user with reasoning (matches user's interests, fits schedule, friends attending, etc.). 
5. D-018: Event RSVP status and reminders (going/interested/declined, notifications, waitlists). 
6. D-019: Social graphs and connections relevant to college event attendance (friends also attending, mutual connections, group invites).



7. **Extra Details**  
   - Things like: does it need the internet? Does it store data on the device? Does it need any iPhone permissions (camera, location, etc.)? Does it need dark mode?
* Internet Connection:Required for syncing data, updating event recommendations, messaging, RSVP updates, and integrating with Google Calendar and cloud storage. 
* Google Calendar Integration:The app must securely request and store permission tokens to read/write users’ Google Calendar data, displaying their schedule and adding events directly.
* Device Storage:Should locally cache event, schedule, and profile data for quick offline access (such as viewing the calendar or basic event details), but keep all sensitive or up-to-date info in the cloud for reliability and cross-device use. 
* Authentication:Supports secure sign-in (likely OAuth with Google, university SSO, or email link) for user identity and calendar integration.
* Permissions Needed:
    * Calendar access (to read/write Google Calendar).
    * Notifications (timely alerts for events, RSVPs, messages, and reminders).
    * Contacts (if you enable “invite friends” via phone/email, optional).
    * Location (optional but useful—recommended events can be nearby, or to map event venues).
    * Camera and Photos (optional—if you allow users to upload profile pictures, post event photos, etc.).
* Dark Mode:Strongly recommended for accessibility and comfort; support both light and dark modes.
* Push Notifications:To alert users about event reminders, friend activity, RSVPs, and direct messages.
* Data Privacy:Needs transparent privacy settings, allowing users to control what is shared and with whom (events, schedule, interests, etc.).
* Third-party API Integrations:In addition to Google Calendar, consider APIs for campus event feeds or club platforms, if available.
* Analytics:Collect anonymized usage analytics to help improve recommendations, measure engagement, and spot problems.
* App Platforms:prioritize IOS usage

8. **Build Steps** (B-001, B-002, …)  
   - A simple step-by-step order to build the app from start to finish.  
   - Each step should refer back to the numbers above (e.g., “Build S-001 and F-001 first, then add D-001 to save data”).Build Steps (B-001, B-002, …)
B-001: Plan and Design Everything
* Write out your app’s main goals (see Section 2).
* Draw rough sketches of all screens (see Section 5) on paper or use a simple app.
* Make sure the colors, buttons, and fonts are easy to see and use for everyone.
B-002: Set Up Xcode Project
* Open Xcode and make a new project for your app.
* Pick "SwiftUI App" as the type.
* Name your app, choose an icon and colors you like (Section 2).
B-003: Create Main Friends Page (S-001, F-015)
* Build the screen that shows your friends list.
* Add buttons to see their calendar or invite new friends.
* Make sure users can add/remove friends easily (US-002).
B-004: Make Events Page (S-002, F-013, D-014)
* Show personalized event suggestions based on user interests and free time.
* Use simple cards or lists for events.
B-005: Make Profile & Onboarding Screens (S-003, S-013, F-014)
* Show user info, connected Google Calendar, and interests.
* Create setup questions for sign up (school, year, interests, clubs).
* Check that users can edit their profile anytime.
B-006: Set Up Alerts and Notifications (S-004, F-006)
* Show alerts for new events, invites, reminders.
* Add permission requests for notifications and calendar (Extra Details).
B-007: Event Details & RSVP Flow (S-005, F-003, D-018)
* Build screen with event info, RSVP buttons, and add to calendar option.
* Allow users to see who is coming and send/accept invites.
B-008: Build Chat & Message Screens (S-007, F-004)
* Make chat list and chat detail screens.
* Let users start group chats, send invites, and share calendars.
B-009: Add Calendar View (S-008, F-001, D-001, D-007)
* Create a screen to show user’s full schedule in a calendar.
* Let users see free time easily.
B-010: Edit Interests & Preferences (S-009, F-014, D-015)
* Build the screen to set and change interests for better event suggestions.
* Save answers and make suggestions match those choices.
B-011: Build Club/Organization Directory (S-010, D-014)
* Make a screen with club lists, join buttons, and event info.
B-012: Add Search & Explore Features (S-011, F-011)
* Add ways to search for events, people, and clubs by name or tags.
B-013: Add Settings and Help Screens (S-012, S-014, F-007, F-008)
* Let users change privacy, notifications, connected accounts, and see help.
* Explain what is private and what is shared (Extra Details).
B-014: Data Connections and API Setup
* Connect app to Google Calendar API for schedule syncing (see Extra Details).
* Connect to contacts (if allowed) for inviting friends.
* Allow social media linking if wanted (F-005).
B-015: Testing
* Try everything with your own test account.
* Ask friends or students to use it and give feedback (Extra Details).
* Fix anything that is hard, confusing, or broken.
B-016: Final Polish & Launch
* Double check colors and fonts for accessibility (Extra Details).
* Make sure error messages show if something goes wrong (F-001).
* Submit to the App Store.




## Style & Clarity Rules
- Keep it simple.
- Use short sentences.
- No advanced architecture or design patterns.
- No heavy technical words unless explained in plain English.
- Format this document in markdown







