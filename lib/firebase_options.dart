// ⚠️ PLACEHOLDER — DO NOT SHIP WITH THESE VALUES.
//
// This file mimics the shape that `flutterfire configure` generates so the
// project compiles immediately. Replace it by running, from the project
// root, against your real Firebase project:
//
//   dart pub global activate flutterfire_cli
//   flutterfire configure
//
// That command overwrites this file with real per-platform credentials and
// registers the platform apps in your Firebase project automatically.

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux. '
          'Run `flutterfire configure` to add this platform.',
        );
      default:
        return web;
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'REPLACE_WITH_FLUTTERFIRE_CONFIGURE_OUTPUT',
    appId: 'REPLACE_WITH_FLUTTERFIRE_CONFIGURE_OUTPUT',
    messagingSenderId: 'REPLACE_WITH_FLUTTERFIRE_CONFIGURE_OUTPUT',
    projectId: 'voltguard-REPLACE',
    authDomain: 'voltguard-REPLACE.firebaseapp.com',
    storageBucket: 'voltguard-REPLACE.appspot.com',
    databaseURL: 'https://voltguard-REPLACE-default-rtdb.firebaseio.com',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'REPLACE_WITH_FLUTTERFIRE_CONFIGURE_OUTPUT',
    appId: 'REPLACE_WITH_FLUTTERFIRE_CONFIGURE_OUTPUT',
    messagingSenderId: 'REPLACE_WITH_FLUTTERFIRE_CONFIGURE_OUTPUT',
    projectId: 'voltguard-REPLACE',
    storageBucket: 'voltguard-REPLACE.appspot.com',
    databaseURL: 'https://voltguard-REPLACE-default-rtdb.firebaseio.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'REPLACE_WITH_FLUTTERFIRE_CONFIGURE_OUTPUT',
    appId: 'REPLACE_WITH_FLUTTERFIRE_CONFIGURE_OUTPUT',
    messagingSenderId: 'REPLACE_WITH_FLUTTERFIRE_CONFIGURE_OUTPUT',
    projectId: 'voltguard-REPLACE',
    storageBucket: 'voltguard-REPLACE.appspot.com',
    databaseURL: 'https://voltguard-REPLACE-default-rtdb.firebaseio.com',
    iosBundleId: 'com.voltguard.app',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'REPLACE_WITH_FLUTTERFIRE_CONFIGURE_OUTPUT',
    appId: 'REPLACE_WITH_FLUTTERFIRE_CONFIGURE_OUTPUT',
    messagingSenderId: 'REPLACE_WITH_FLUTTERFIRE_CONFIGURE_OUTPUT',
    projectId: 'voltguard-REPLACE',
    storageBucket: 'voltguard-REPLACE.appspot.com',
    databaseURL: 'https://voltguard-REPLACE-default-rtdb.firebaseio.com',
    iosBundleId: 'com.voltguard.app',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'REPLACE_WITH_FLUTTERFIRE_CONFIGURE_OUTPUT',
    appId: 'REPLACE_WITH_FLUTTERFIRE_CONFIGURE_OUTPUT',
    messagingSenderId: 'REPLACE_WITH_FLUTTERFIRE_CONFIGURE_OUTPUT',
    projectId: 'voltguard-REPLACE',
    storageBucket: 'voltguard-REPLACE.appspot.com',
  );
}
