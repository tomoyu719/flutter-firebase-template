# Flutter Firebase Template

A Flutter project template with Firebase integration and multi-environment support (dev/stg/prod).

## Features

- Firebase Core, Auth, Firestore, Storage, Messaging, Analytics, Remote Config, Crashlytics
- Multi-environment configuration (Development, Staging, Production)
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

Run the following command for each environment:

```bash
# Development
flutterfire configure --project=your-dev-project-id \
  --out=lib/core/config/firebase_options/firebase_options_dev.dart \
  --ios-bundle-id=com.example.flutterFirebaseTemplate.dev \
  --android-package-name=com.example.flutter_firebase_template.dev

# Staging
flutterfire configure --project=your-stg-project-id \
  --out=lib/core/config/firebase_options/firebase_options_stg.dart \
  --ios-bundle-id=com.example.flutterFirebaseTemplate.stg \
  --android-package-name=com.example.flutter_firebase_template.stg

# Production
flutterfire configure --project=your-prod-project-id \
  --out=lib/core/config/firebase_options/firebase_options_prod.dart \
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
# Development
flutter run -t lib/main_dev.dart

# Staging
flutter run -t lib/main_stg.dart

# Production
flutter run -t lib/main_prod.dart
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
├── main.dart              # Bootstrap function
├── main_dev.dart          # Development entry point
├── main_stg.dart          # Staging entry point
└── main_prod.dart         # Production entry point
```

## Troubleshooting

### iOS Simulator Crash on Launch

If the app crashes immediately on iOS with `SIGABRT` in `FIRApp.m`, the Firebase configuration is missing or invalid:

1. Ensure you have run `flutterfire configure` for your environment
2. Verify `GoogleService-Info.plist` exists in `ios/Runner/`
3. Check that `firebase_options_*.dart` files contain valid credentials (not placeholder values)
