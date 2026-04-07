import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'dart:io';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notifications =
  FlutterLocalNotificationsPlugin();

  /// 🔥 INIT (app start me call karna)
  static Future<void> init() async {
    const AndroidInitializationSettings androidSettings =
    AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings settings = InitializationSettings(
      android: androidSettings,
    );

    await _notifications.initialize(settings);
  }

  /// 🔥 Android 13+ permission fix
  static Future<void> requestPermission() async {
    if (Platform.isAndroid) {
      final android = _notifications
          .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();

      await android?.requestNotificationsPermission();
    }
  }

  /// 🔥 SHOW NOTIFICATION (safe + no crash)
  static Future<void> showNotification(
      String title,
      String body,
      ) async {
    try {
      const AndroidNotificationDetails androidDetails =
      AndroidNotificationDetails(
        'product_channel_id', // 🔥 unique id
        'Product Notifications',
        channelDescription: 'Notification for new products',
        importance: Importance.max,
        priority: Priority.high,
        playSound: true,
      );

      const NotificationDetails details = NotificationDetails(
        android: androidDetails,
      );

      await _notifications.show(
        DateTime.now().millisecondsSinceEpoch ~/ 1000, // 🔥 stable id
        title,
        body,
        details,
      );
    } catch (e) {
      print("Notification Error: $e");
    }
  }
}