import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Firebase configuration for Staging environment.
///
/// Run the following command to generate this file:
/// ```bash
/// flutterfire configure --project=your-stg-project-id --out=lib/core/config/firebase_options/firebase_options_stg.dart
/// ```
class FirebaseOptionsStg {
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
          'FirebaseOptionsStg have not been configured for macos - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.windows:
        throw UnsupportedError(
          'FirebaseOptionsStg have not been configured for windows - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.linux:
        throw UnsupportedError(
          'FirebaseOptionsStg have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'FirebaseOptionsStg are not supported for this platform.',
        );
    }
  }

  // TODO: Replace with your Firebase Stg project configuration
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'YOUR_STG_WEB_API_KEY',
    appId: 'YOUR_STG_WEB_APP_ID',
    messagingSenderId: 'YOUR_STG_MESSAGING_SENDER_ID',
    projectId: 'your-stg-project-id',
    authDomain: 'your-stg-project-id.firebaseapp.com',
    storageBucket: 'your-stg-project-id.appspot.com',
    measurementId: 'YOUR_STG_MEASUREMENT_ID',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'YOUR_STG_ANDROID_API_KEY',
    appId: 'YOUR_STG_ANDROID_APP_ID',
    messagingSenderId: 'YOUR_STG_MESSAGING_SENDER_ID',
    projectId: 'your-stg-project-id',
    storageBucket: 'your-stg-project-id.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'YOUR_STG_IOS_API_KEY',
    appId: 'YOUR_STG_IOS_APP_ID',
    messagingSenderId: 'YOUR_STG_MESSAGING_SENDER_ID',
    projectId: 'your-stg-project-id',
    storageBucket: 'your-stg-project-id.appspot.com',
    iosBundleId: 'com.example.flutterFirebaseTemplate.stg',
  );
}
