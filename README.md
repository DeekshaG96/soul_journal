# Soul Journal 📔✨

A comprehensive journaling, mood tracking, and habit building application built with Flutter.

## 🌟 Features

*   **Journaling**: Write minimal and expressive diary entries.
*   **Mood Tracking**: Keep track of your daily emotions and visualize trends over time using interactive charts.
*   **Habit Builder**: Set and track daily habits to build a better routine.
*   **Secure Authentication**: Log in securely using Firebase Auth.
*   **Cloud Sync**: All your entries, moods, and habits are backed up and synced seamlessly using Firebase Cloud Firestore.
*   **Local Notifications**: Friendly reminders to keep you on track with your journaling and habits.
*   **Beautiful UI**: Polished, smooth interface featuring Google Fonts and Cupertino icons.

## 🛠️ Tech Stack & Packages

*   **Framework**: [Flutter](https://flutter.dev/)
*   **State Management**: [Riverpod](https://riverpod.dev/) (`flutter_riverpod: ^3.3.1`)
*   **Backend as a Service**: Firebase
    *   `firebase_core: ^4.5.0`
    *   `firebase_auth: ^6.2.0`
    *   `cloud_firestore: ^6.1.3`
*   **Local Storage**: `shared_preferences: ^2.5.4`
*   **Data Visualization**: `fl_chart: ^1.2.0`
*   **Reminders/Notifications**: `flutter_local_notifications: ^20.1.0`
*   **Typography**: `google_fonts: ^8.0.2`

## 🚀 Getting Started

To get a local copy up and running, follow these simple steps.

### Prerequisites

*   Flutter SDK (^3.9.2)
*   Dart SDK
*   Firebase project configured for your application.

### Installation

1. Clone the repo
   ```sh
   git clone https://github.com/DeekshaG96/soul_journal.git
   ```
2. Navigate to the project directory
   ```sh
   cd soul_journal
   ```
3. Install dependencies
   ```sh
   flutter pub get
   ```
4. Configure Firebase
   Ensure you've registered your app on Firebase Console, and placed the `google-services.json` (Android) and `GoogleService-Info.plist` (iOS) in the appropriate directories.
5. Run the app
   ```sh
   flutter run
   ```

## 📂 Project Structure

*   `lib/providers/`: Riverpod state management files (`auth_provider.dart`, `journal_provider.dart`, `habit_provider.dart`, `mood_provider.dart`).
*   `lib/services/`: Core logic and third-party integrations (e.g., `notification_service.dart`).
*   `lib/screens/`: UI Views and pages.
*   `lib/models/`: Data classes.

## 👤 Author

*   **Deeksha** - [GitHub Profile](https://github.com/DeekshaG96)
