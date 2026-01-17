import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Firebase configuration for Production environment.
///
/// Run the following command to generate this file:
/// ```bash
/// flutterfire configure --project=your-prod-project-id --out=lib/core/config/firebase_options/firebase_options_prod.dart
/// ```
class FirebaseOptionsProd {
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
          'FirebaseOptionsProd have not been configured for macos - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.windows:
        throw UnsupportedError(
          'FirebaseOptionsProd have not been configured for windows - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.linux:
        throw UnsupportedError(
          'FirebaseOptionsProd have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'FirebaseOptionsProd are not supported for this platform.',
        );
    }
  }

  // TODO: Replace with your Firebase Prod project configuration
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'YOUR_PROD_WEB_API_KEY',
    appId: 'YOUR_PROD_WEB_APP_ID',
    messagingSenderId: 'YOUR_PROD_MESSAGING_SENDER_ID',
    projectId: 'your-prod-project-id',
    authDomain: 'your-prod-project-id.firebaseapp.com',
    storageBucket: 'your-prod-project-id.appspot.com',
    measurementId: 'YOUR_PROD_MEASUREMENT_ID',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'YOUR_PROD_ANDROID_API_KEY',
    appId: 'YOUR_PROD_ANDROID_APP_ID',
    messagingSenderId: 'YOUR_PROD_MESSAGING_SENDER_ID',
    projectId: 'your-prod-project-id',
    storageBucket: 'your-prod-project-id.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'YOUR_PROD_IOS_API_KEY',
    appId: 'YOUR_PROD_IOS_APP_ID',
    messagingSenderId: 'YOUR_PROD_MESSAGING_SENDER_ID',
    projectId: 'your-prod-project-id',
    storageBucket: 'your-prod-project-id.appspot.com',
    iosBundleId: 'com.example.flutterFirebaseTemplate',
  );
}
