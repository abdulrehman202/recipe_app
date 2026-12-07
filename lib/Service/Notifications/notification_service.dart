// ignore_for_file: deprecated_member_use

import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // Runs in a separate isolate when the app is in the background/terminated.
  // FCM shows "notification" payloads automatically, so usually nothing to do.
}

class NotificationService {
  NotificationService();

  FirebaseFirestore db = FirebaseFirestore.instance;
  final _messaging = FirebaseMessaging.instance;
  final _local = FlutterLocalNotificationsPlugin();

  static const _channel = AndroidNotificationChannel(
    'habit_reminders',
    'Habit reminders',
    description: 'Reminders to complete your habits',
    importance: Importance.high,
  );

  Future<void> init({void Function(Map<String, dynamic> data)? onTap}) async {
    // Permission (iOS + Android 13+)
    await _messaging.requestPermission(alert: true, badge: true, sound: true);

    // Local notifications setup
    const initSettings = InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      iOS: DarwinInitializationSettings(),
    );
    await _local.initialize(
       initSettings,
      onDidReceiveNotificationResponse: (resp) {
        // Tapped a local notification (foreground case)
        if (resp.payload != null && onTap != null) {
          onTap({'payload': resp.payload});
        }
      },
    );
    await _local
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(_channel);

    // Foreground: FCM doesn't display notifications by itself, so we do.
    FirebaseMessaging.onMessage.listen((message) {
      final n = message.notification;
      if (n == null) return;
      _local.show(
        n.hashCode,
        n.title,
        n.body,
        NotificationDetails(
          android: AndroidNotificationDetails(
            _channel.id,
            _channel.name,
            channelDescription: _channel.description,
            importance: Importance.high,
            priority: Priority.high,
          ),
          iOS: const DarwinNotificationDetails(),
        ),
        payload: message.data['habitId'],
      );
    });

    // App opened from background by tapping a notification
    FirebaseMessaging.onMessageOpenedApp.listen((m) => onTap?.call(m.data));

    // App opened from terminated state by tapping a notification
    final initial = await _messaging.getInitialMessage();
    if (initial != null) onTap?.call(initial.data);

    // Keep backend in sync if the token rotates
    _messaging.onTokenRefresh.listen(_sendTokenToBackend);
  }

  /// Call after the user logs in.
  Future<void> registerDevice(String uid) async {
    final token = await _messaging.getToken();
    if (token != null) await db.collection('fcmTokens').doc(uid).set({'userId':uid, 'token':token});
    // await _sendTokenToBackend(token);
  }

  /// Call on logout.
  Future<void> unregisterDevice() async {
    final token = await _messaging.getToken();
    if (token != null) {
      // await db.collection('token').doc(token).delete();
    }
    await _messaging.deleteToken();
  }

  Future<void> _sendTokenToBackend(String token) async {
    try {
      await db.collection('token').doc(token).set({'token':token});
    } catch (_) {
      // Retry later / log
    }
  }
}