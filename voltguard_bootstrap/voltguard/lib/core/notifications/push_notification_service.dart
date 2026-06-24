import 'dart:developer';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final pushNotificationServiceProvider = Provider<PushNotificationService>((ref) {
  return PushNotificationService(FirebaseMessaging.instance);
});

class PushNotificationService {
  PushNotificationService(this._messaging);

  final FirebaseMessaging _messaging;

  /// Request permission and initialize listeners for FCM.
  Future<void> initialize() async {
    // Request permission (required on iOS and Web)
    final settings = await _messaging.requestPermission(
      alert: true,
      announcement: true,
      badge: true,
      carPlay: false,
      criticalAlert: true,
      provisional: false,
      sound: true,
    );

    log('User granted notification permission: \${settings.authorizationStatus}');

    if (settings.authorizationStatus == AuthorizationStatus.authorized ||
        settings.authorizationStatus == AuthorizationStatus.provisional) {
      // Get the token for this device
      final token = await _messaging.getToken();
      log('FCM Token: \$token');
      // TODO: Save token to Firestore user document for targeted messaging

      // Setup foreground message listener
      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        log('Received foreground message: \${message.notification?.title}');
        _handleIncomingMessage(message);
      });

      // Setup background/terminated message click handler
      FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
        log('Message clicked! \${message.messageId}');
        // TODO: Navigate to specific incident/alert screen via GoRouter based on message.data
      });
    }
  }

  void _handleIncomingMessage(RemoteMessage message) {
    // In a real app, this could trigger a local flushbar/snackbar
    // or add to an in-memory stream that the UI listens to.
    final data = message.data;
    if (data.containsKey('type')) {
      switch (data['type']) {
        case 'incident':
          log('Handling incident notification');
          break;
        case 'alert':
          log('Handling alert notification');
          break;
        default:
          log('Handling generic push notification');
      }
    }
  }

  /// Subscribe the device to a specific topic (e.g., 'sector_7g_alerts')
  Future<void> subscribeToTopic(String topic) async {
    await _messaging.subscribeToTopic(topic);
  }

  /// Unsubscribe from a topic
  Future<void> unsubscribeFromTopic(String topic) async {
    await _messaging.unsubscribeFromTopic(topic);
  }
}

// Background message handler (must be a top-level function)
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // Initialize Firebase if not already initialized in the isolate
  // await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  log('Handling a background message: \${message.messageId}');
}
