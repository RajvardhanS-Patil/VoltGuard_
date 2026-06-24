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
    apiKey: 'AIzaSyAwFbd7HPlDb3hx3-bpC939lgrVFdEh0Qw',
    appId: '1:1008422980843:web:4e5c9b723eec7e623e82ae',
    messagingSenderId: '1008422980843',
    projectId: 'voltguard-5d05c',
    authDomain: 'voltguard-5d05c.firebaseapp.com',
    databaseURL: 'https://voltguard-5d05c-default-rtdb.asia-southeast1.firebasedatabase.app',
    storageBucket: 'voltguard-5d05c.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDPieoqpbjAJkoLK-DPhlo1JImAlfEejTU',
    appId: '1:1008422980843:android:698a4206b79be07a3e82ae',
    messagingSenderId: '1008422980843',
    projectId: 'voltguard-5d05c',
    databaseURL: 'https://voltguard-5d05c-default-rtdb.asia-southeast1.firebasedatabase.app',
    storageBucket: 'voltguard-5d05c.firebasestorage.app',
  );
  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyALCq6cTjmapGJX4Anp-ZNBUMun1qnyEhY',
    appId: '1:1008422980843:ios:116fd8932b2e34d73e82ae',
    messagingSenderId: '1008422980843',
    projectId: 'voltguard-5d05c',
    databaseURL: 'https://voltguard-5d05c-default-rtdb.asia-southeast1.firebasedatabase.app',
    storageBucket: 'voltguard-5d05c.firebasestorage.app',
    iosClientId: '1008422980843-2rump08b5sqvo3svgmhvpfmdqro2ce5m.apps.googleusercontent.com',
    iosBundleId: 'com.example.voltguard',
  );
  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyALCq6cTjmapGJX4Anp-ZNBUMun1qnyEhY',
    appId: '1:1008422980843:ios:116fd8932b2e34d73e82ae',
    messagingSenderId: '1008422980843',
    projectId: 'voltguard-5d05c',
    databaseURL: 'https://voltguard-5d05c-default-rtdb.asia-southeast1.firebasedatabase.app',
    storageBucket: 'voltguard-5d05c.firebasestorage.app',
    iosClientId: '1008422980843-2rump08b5sqvo3svgmhvpfmdqro2ce5m.apps.googleusercontent.com',
    iosBundleId: 'com.example.voltguard',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyAwFbd7HPlDb3hx3-bpC939lgrVFdEh0Qw',
    appId: '1:1008422980843:web:e74a28a6b287867b3e82ae',
    messagingSenderId: '1008422980843',
    projectId: 'voltguard-5d05c',
    authDomain: 'voltguard-5d05c.firebaseapp.com',
    databaseURL: 'https://voltguard-5d05c-default-rtdb.asia-southeast1.firebasedatabase.app',
    storageBucket: 'voltguard-5d05c.firebasestorage.app',
  );
}
