import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Firebase configuration for Development environment.
///
/// Run the following command to generate this file:
/// ```bash
/// flutterfire configure --project=your-dev-project-id --out=lib/core/config/firebase_options/firebase_options_dev.dart
/// ```
class FirebaseOptionsDev {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        throw UnsupportedError(
          'FirebaseOptionsDev have not been configured for macos - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.windows:
        throw UnsupportedError(
          'FirebaseOptionsDev have not been configured for windows - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.linux:
        throw UnsupportedError(
          'FirebaseOptionsDev have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'FirebaseOptionsDev are not supported for this platform.',
        );
    }
  }

  // TODO: Replace with your Firebase Dev project configuration
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'YOUR_DEV_WEB_API_KEY',
    appId: 'YOUR_DEV_WEB_APP_ID',
    messagingSenderId: 'YOUR_DEV_MESSAGING_SENDER_ID',
    projectId: 'your-dev-project-id',
    authDomain: 'your-dev-project-id.firebaseapp.com',
    storageBucket: 'your-dev-project-id.appspot.com',
    measurementId: 'YOUR_DEV_MEASUREMENT_ID',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'YOUR_DEV_ANDROID_API_KEY',
    appId: 'YOUR_DEV_ANDROID_APP_ID',
    messagingSenderId: 'YOUR_DEV_MESSAGING_SENDER_ID',
    projectId: 'your-dev-project-id',
    storageBucket: 'your-dev-project-id.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'YOUR_DEV_IOS_API_KEY',
    appId: 'YOUR_DEV_IOS_APP_ID',
    messagingSenderId: 'YOUR_DEV_MESSAGING_SENDER_ID',
    projectId: 'your-dev-project-id',
    storageBucket: 'your-dev-project-id.appspot.com',
    iosBundleId: 'com.example.flutterFirebaseTemplate.dev',
  );
}
