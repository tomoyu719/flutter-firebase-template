import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';
import 'core/config/env_config.dart';
import 'core/services/firebase/firebase_service.dart';

Future<void> main() async {
  await bootstrap(Flavor.dev);
}

Future<void> bootstrap(Flavor flavor) async {
  WidgetsFlutterBinding.ensureInitialized();

  EnvConfig.initialize(flavor);

  await FirebaseService.initialize();

  runApp(
    const ProviderScope(
      child: App(),
    ),
  );
}
