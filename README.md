# Personal Profile Card

A simple Flutter app displaying a personal profile card with Follow and View Profile actions.

## Project Structure

```
profile_card_app/
├── pubspec.yaml
└── lib/
    ├── main.dart                       # App entry point (StatelessWidget)
    ├── models/
    │   └── user_profile.dart           # UserProfile data model
    ├── screens/
    │   └── profile_screen.dart         # Main screen (StatefulWidget, holds isFollowing state)
    └── widgets/
        ├── profile_card.dart           # Card UI (avatar, name, bio, contact, buttons)
        └── profile_details_dialog.dart # AlertDialog shown by "View Profile"
```

## How to Run

1. Copy the `lib/` folder and `pubspec.yaml` into a Flutter project (or use this folder directly if it already has `android/`, `ios/`, etc. from `flutter create .`).
2. Install dependencies:
   ```
   flutter pub get
   ```
3. Run the app:
   ```
   flutter run
   ```

## Features

- **Profile Card**: CircleAvatar, name, profession, bio — built with `Card`.
- **Contact Info**: Email and phone shown with icons.
- **Follow Button**: Toggles state with `setState()` and shows a `SnackBar`.
- **View Profile Button**: Opens an `AlertDialog` with full user details.
