import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

import '../../config/env_config.dart';
import '../../config/firebase_options/firebase_options_dev.dart';
import '../../config/firebase_options/firebase_options_stg.dart';
import '../../config/firebase_options/firebase_options_prod.dart';

class FirebaseService {
  static Future<void> initialize() async {
    final options = _getFirebaseOptions();

    await Firebase.initializeApp(options: options);

    await _initializeCrashlytics();
    await _initializeMessaging();
  }

  static FirebaseOptions _getFirebaseOptions() {
    return switch (EnvConfig.instance.flavor) {
      Flavor.dev => FirebaseOptionsDev.currentPlatform,
      Flavor.stg => FirebaseOptionsStg.currentPlatform,
      Flavor.prod => FirebaseOptionsProd.currentPlatform,
    };
  }

  static Future<void> _initializeCrashlytics() async {
    if (kIsWeb) return;

    await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(
      EnvConfig.instance.isProd,
    );

    FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;

    PlatformDispatcher.instance.onError = (error, stack) {
      FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
      return true;
    };
  }

  static Future<void> _initializeMessaging() async {
    final messaging = FirebaseMessaging.instance;

    await messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  }
}

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
}
