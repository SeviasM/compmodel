# SmartHealth Medical Aid Application

## Overview
SmartHealth is a demo prototype mobile application for a local medical aid company. This Flutter application provides a complete claims management system with user authentication, claim submission, and notifications.

## Features Implemented

### 1. Authentication (SQLite-based)
- **Registration Screen**: Users can create new accounts with full name, email, and password
- **Login Screen**: Secure login with email and password validation
- Form validation for all inputs
- Demo credentials: `demo@smarthealth.com` / `demo123`

### 2. Personal Medical Information
- Display user profile information
- Membership number (auto-generated)
- Medical aid plan details
- Member since date
- Read-only profile view

### 3. Monthly Claims Tracking
- Card-based UI for claims list
- Each claim displays:
  - Claim ID
  - Date
  - Amount
  - Status (Pending/Approved/Rejected)
- Color-coded status indicators:
  - Green: Approved
  - Orange: Pending
  - Red: Rejected
- Filter claims by status
- Pull-to-refresh functionality

### 4. Submit New Claim
- Form with fields:
  - Claim title
  - Amount (ZAR)
  - Date picker
  - Mock document picker
- Automatic status set to "Pending"
- Success confirmation dialog
- Automatic notification creation

### 5. Notifications
- List view of all notifications
- Unread/read indicators
- Unread notification count badge
- Mark individual or all notifications as read
- Relative time display (e.g., "2 hours ago")

## Technology Stack

- **Framework**: Flutter (Dart)
- **Database**: SQLite (sqflite + path_provider)
- **UI**: Material Design
- **State Management**: setState (simple and effective)

## Project Structure

```
lib/
├── main.dart                           # App entry point
├── database/
│   └── database_helper.dart           # SQLite database operations
├── models/
│   ├── user.dart                      # User model
│   ├── claim.dart                     # Claim model
│   └── notification_model.dart        # Notification model
├── screens/
│   ├── splash_screen.dart             # Animated splash screen
│   ├── login_screen.dart              # Login with validation
│   ├── register_screen.dart           # User registration
│   ├── dashboard_screen.dart          # Main dashboard with stats
│   ├── profile_screen.dart            # User profile view
│   ├── claims_screen.dart             # Claims list with filters
│   ├── submit_claim_screen.dart       # Submit new claim form
│   └── notifications_screen.dart      # Notifications center
├── widgets/
│   ├── custom_button.dart             # Reusable button widget
│   ├── custom_textfield.dart          # Reusable text field widget
│   └── claim_card.dart                # Claim card component
└── utils/
    └── theme.dart                      # App theme and colors
```

## Demo Data

The application comes pre-loaded with demo data:

### Demo User
- **Email**: demo@smarthealth.com
- **Password**: demo123
- **Name**: Seviac Nust
- **Membership**: SH-2024-001
- **Plan**: Premium Plan

### Sample Claims
1. General Consultation - R850.00 (Approved)
2. Blood Test - R1,200.00 (Approved)
3. Dental Checkup - R650.00 (Pending)
4. X-Ray Imaging - R2,500.00 (Rejected)

### Sample Notifications
- Claim approval notifications
- Claim review notifications
- Welcome message

## How to Run

### Prerequisites
- Flutter SDK installed (latest stable version)
- Android Studio / VS Code with Flutter extensions
- Android Emulator or physical device

### Steps
1. Navigate to the project directory:
   ```bash
   cd smart_health_app
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Check for issues (optional):
   ```bash
   flutter analyze
   ```

4. Run the app:
   ```bash
   flutter run
   ```

## User Flow

1. **Splash Screen** (3 seconds)
   - Animated logo and loading indicator

2. **Login Screen**
   - Use demo credentials or create new account
   - Form validation for email and password

3. **Dashboard**
   - Overview of claims statistics
   - Quick actions for common tasks
   - Navigation via bottom navigation bar

4. **Claims Management**
   - View all claims
   - Filter by status
   - Submit new claims
   - View claim details

5. **Profile**
   - View medical information
   - Access settings
   - Logout

6. **Notifications**
   - View all notifications
   - Unread badge indicator
   - Mark as read functionality

## UI/UX Features

- **Medical Theme**: Teal/blue color palette
- **Rounded Corners**: Modern card-based design
- **Icons**: Meaningful icons throughout
- **Spacing**: Proper padding and margins
- **Feedback**: Snackbars and dialogs for user actions
- **Responsive**: Works on different screen sizes
- **Animations**: Smooth transitions and loading states

## Database Schema

### Users Table
- id (INTEGER PRIMARY KEY)
- fullName (TEXT)
- email (TEXT UNIQUE)
- password (TEXT)
- membershipNumber (TEXT)
- medicalPlan (TEXT)
- createdAt (TEXT)

### Claims Table
- id (INTEGER PRIMARY KEY)
- userId (INTEGER)
- claimTitle (TEXT)
- amount (REAL)
- date (TEXT)
- status (TEXT)
- document (TEXT)
- createdAt (TEXT)

### Notifications Table
- id (INTEGER PRIMARY KEY)
- userId (INTEGER)
- message (TEXT)
- isRead (INTEGER)
- createdAt (TEXT)

## Key Features for Demo

- ✅ Clean, professional UI
- ✅ Full SQLite integration
- ✅ Pre-loaded demo data
- ✅ Form validation
- ✅ Color-coded statuses
- ✅ Responsive design
- ✅ Bottom navigation
- ✅ Pull-to-refresh
- ✅ Success/error feedback
- ✅ Well-commented code

## Notes

- This is a **demo/prototype** application
- No real authentication or security implementation
- No backend or cloud services
- All data stored locally in SQLite
- Mock file picker for documents
- Suitable for academic submission/demonstration

## Testing

Run the basic widget test:
```bash
flutter test
```

## Future Enhancements (Not Implemented)

- Real backend integration
- Actual document upload
- Push notifications
- Biometric authentication
- Claims history export
- Multi-language support

## Support

For issues or questions about the code, refer to:
- Flutter documentation: https://flutter.dev/docs
- SQLite package: https://pub.dev/packages/sqflite

---

**Developer**: SmartHealth Demo Team
**Version**: 1.0.0
**Last Updated**: January 2026
