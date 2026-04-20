import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:url_launcher/url_launcher.dart';

class FirebaseUtils {
  static Future<void> initializeFirebase() async {
    // Request notification permission
    PermissionStatus status = await Permission.notification.request();
    if (status == PermissionStatus.limited ||
        status == PermissionStatus.granted) {
    } else {
      return;
    }

    FirebaseMessaging messaging = FirebaseMessaging.instance;
    NotificationSettings settings = await messaging.requestPermission(
      alert: true,
      badge: true,
      provisional: false,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
    } else {
      print('User declined or has not accepted permission');
    }

    // Handle initial message when app is opened from notification
    FirebaseMessaging.instance.getInitialMessage().then((message) {
      if (message != null) {
        print("${message.data}");
        if (message.data.isNotEmpty) {
          _handleNotificationTap(message.data);
        }
      }
    });

    // Handle when app is in foreground
    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      print("${message.data}");
      // Handle foreground messages if needed
    });

    // Handle when app is opened from notification
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print("${message.data}");
      if (message.data.isNotEmpty) {
        _handleNotificationTap(message.data);
      }
    });
  }

  static void _handleNotificationTap(Map<String, dynamic> data) {
    if (data.isNotEmpty) {
      if ((data['iosUrl'] as String).contains('http') && Platform.isIOS) {
        launchUrl(Uri.parse(data['iosUrl']));
      } else if ((data['androidUrl'] as String).contains('http') &&
          Platform.isAndroid) {
        launchUrl(Uri.parse(data['androidUrl']));
      }
    }
  }
}
