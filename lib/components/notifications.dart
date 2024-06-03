import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:cmsc_23_project/screens/DonorView/homepage/affiliated_donations/affiliated-donation-list.dart';


class NotificationService {
  const NotificationService._();

  static final FlutterLocalNotificationsPlugin _notificationsPlugin =
    FlutterLocalNotificationsPlugin();

  static const AndroidNotificationChannel _androidChannel =
    AndroidNotificationChannel(
      'high_importance_channel',
      'high_importance_channel',
      description: 'description',
      importance: Importance.max,
      playSound: true,
    );

    static NotificationDetails _notificationDetails(){
      return NotificationDetails(
        android: AndroidNotificationDetails(
          _androidChannel.id,
          _androidChannel.name,
          channelDescription: _androidChannel.description,
          importance: Importance.max,
          priority: Priority.max,
          playSound: true,
          icon: '@mipmap/ic_launcher'
        )
      );
    }

    static Future<void> initializedNotification() async {
      const AndroidInitializationSettings androidInitializationSettings =
        AndroidInitializationSettings("@mipmap/ic_launcher");

      await _notificationsPlugin.initialize(
        const InitializationSettings(
          android: androidInitializationSettings,
        )
      );
    }

    static void onMessage(RemoteMessage message){
      RemoteNotification? notification = message.notification;
      AndroidNotification? androidNotification = message.notification?.android;
      
      if (notification == null) return;

      if (androidNotification != null) {
        _notificationsPlugin.show(
          notification.hashCode,
          notification.title,
          notification.body,
          _notificationDetails(),
        );
      }
    }

    static void onMessageOpenedApp(BuildContext context, RemoteMessage message){
      RemoteNotification? notification = message.notification;
      AndroidNotification? androidNotification = message.notification?.android;

      if (notification == null) return;
      if (androidNotification != null) { 
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: Text(notification.title ?? "No Title"),
            content: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(notification.body ?? "No body"),
                ],
              ))
          )
          );
      }
    }

    static void configureFirebaseMessaging(BuildContext context) {
      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        print("onMessage: $message");
        onMessage(message);
      });

      FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
        print("onMessageOpenedApp: $message");
        _handleNotificationNavigation(context, message);
      });

    }

    static void _handleNotificationNavigation(
      BuildContext context, RemoteMessage message) {
      RemoteNotification? notification = message.notification;
      AndroidNotification? androidNotification = message.notification?.android;

      if (notification != null && androidNotification != null) {
        // Navigate to the next page here
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => AffiliatedDrive()),
        );
      }
    }
}