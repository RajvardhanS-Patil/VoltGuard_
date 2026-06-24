import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_database/firebase_database.dart';

import 'core/notifications/push_notification_service.dart';
import 'firebase_options.dart';

/// Everything that must happen before `runApp`. Kept separate from
/// main.dart so CI/tests can call the pieces they need without pulling in
/// the full widget tree, and so flavor-specific bootstrap (e.g. pointing
/// at the Firebase Emulator Suite for dev) has one obvious home.
Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Global error capture. Once CrashReportingService exists
  // (Implementation Architecture §9), forward both of these to it instead
  // of just printing.
  FlutterError.onError = (FlutterErrorDetails details) {
    FlutterError.presentError(details);
    if (kDebugMode) debugPrint('[FlutterError] ${details.exceptionAsString()}');
  };

  PlatformDispatcher.instance.onError = (error, stackTrace) {
    if (kDebugMode) debugPrint('[PlatformDispatcher] $error');
    return true;
  };

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  if (!kIsWeb) {
  FirebaseDatabase.instance.setPersistenceEnabled(true);
}

  // Set the background messaging handler early on, as a bare function.
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

  // TODO (next phases, see Implementation Architecture build order):
  //   - Hive.initFlutter() + register adapters (offline cache, §15)
  //   - FirebaseRemoteConfig instance fetch + activate (feature flags)
  //   - Service-layer singletons that need async init before first frame
}
