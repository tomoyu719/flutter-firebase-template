# Flutter Firebase Template

A Flutter project template with Firebase integration for rapid MVP development.

## Features

- Firebase Core, Auth, Firestore, Storage, Messaging, Analytics, Remote Config, Crashlytics
- Riverpod state management
- Go Router navigation

## Prerequisites

- Flutter 3.35+
- Dart 3.9+
- Firebase CLI
- FlutterFire CLI

## Setup

### 1. Install FlutterFire CLI

```bash
dart pub global activate flutterfire_cli
```

### 2. Configure Firebase

```bash
flutterfire configure --project=your-project-id \
  --out=lib/core/config/firebase_options.dart \
  --ios-bundle-id=com.example.flutterFirebaseTemplate \
  --android-package-name=com.example.flutter_firebase_template
```

### 3. Install Dependencies

```bash
flutter pub get
cd ios && pod install && cd ..
```

## Running the App

```bash
flutter run
```

## Project Structure

```
lib/
├── app/                    # App widget and providers
├── core/
│   ├── config/            # Environment and Firebase configuration
│   ├── router/            # Go Router setup
│   └── services/          # Firebase services
├── features/
│   ├── auth/              # Authentication feature
│   ├── home/              # Home feature
│   └── splash/            # Splash screen
└── main.dart              # Entry point
```

## Troubleshooting

### iOS Simulator Crash on Launch

If the app crashes immediately on iOS with `SIGABRT` in `FIRApp.m`, the Firebase configuration is missing or invalid:

1. Ensure you have run `flutterfire configure` for your project
2. Verify `GoogleService-Info.plist` exists in `ios/Runner/`
3. Check that `firebase_options.dart` contains valid credentials (not placeholder values)
