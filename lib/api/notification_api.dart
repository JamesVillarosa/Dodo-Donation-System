import 'dart:convert';
import 'package:googleapis_auth/auth_io.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:http/http.dart' as http;

class NotificationHelper {
  const NotificationHelper._();

  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static final FirebaseFirestore db = FirebaseFirestore.instance;

  static Future<void> setupNotification() async {
    // Request notification permissions
    await _requestNotificationPermission();

    FirebaseMessaging.onBackgroundMessage(_onBackgroundMessage);

    await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: false,
      sound: true,
    );
  }

  static Future<void> _requestNotificationPermission() async {
    FirebaseMessaging messaging = FirebaseMessaging.instance;

    NotificationSettings settings = await messaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      print('User granted permission');
    } else if (settings.authorizationStatus == AuthorizationStatus.provisional) {
      print('User granted provisional permission');
    } else {
      print('User declined or has not accepted permission');
    }
  }

  static Future<void> _onBackgroundMessage(RemoteMessage message) async {
    print('Title: ${message.notification?.title}');
    print('Body: ${message.notification?.body}');
    print('Payload: ${message.data}');
    // Note: setupNotification is not called here to avoid recursive calls.
  }

  static Future<ServiceAccountCredentials> getServiceAccountCredentials() async {
    return ServiceAccountCredentials.fromJson({
      "type": "service_account",
      "project_id": "cmsc-23-project-2c90c",
      "private_key_id": "cba97b3a464291502357345fda8f8452eae0bb2b",
      "private_key": "-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQDCo93TEpJhE4by\nf97gpdlhtjjbJ3KvOHf48q7fQGJySaUUtE00clnafoFuyI9E1XMrIDhl3MBYiV5v\nqGLFVR361Y5PLJ2lnaaj9uxo40NF32kHlUQD2AaA0Z6c5NcCkbrn9eSe2Ke83C68\n54IkjyFbAU+oxnce36AMwp4/ncCPsalh4V/RmGpmCEDrBCzcjLy46ro/zSr+wVQm\nNwYIPzDcKXHNa35HYMdioeGEJS7RLj2E2Dw/6A6hxoLazLH0AtjLpZWKHlJ3BrcD\n7iyJWvYf+uoHff35ib2ipsREDfogEHHCxCxvhqkKJ+mWR+KbhXzVeovdhtTtV2BS\npFxmxJsDAgMBAAECggEAQYmRoIepWByOHMsnjbbqWjdUL565w/wckWuNrEhunZLk\njfMj59v1G1frVxUbAI9qpwPDWbEZ5vXiIXCuSUmevZ34u/oG3wQVXzI+ahbTyQwv\nvkjpTO4JSojKgoOfThMpvv8RytairDnrVtoQ/SRgk9b+LpMc+v1LU+CYDk2c0ATo\nvgF8wWDW+dMPxk2KN224mQWP/Iyw8hVQp9ldsEXtduylLpLMtktP/OGsdzVPof95\n9axgFjec5AD7L5Gmp/M8IXoDWBBsYYk3Bnmr39DsDidU+T5XCLakj8CQMU5WrgpF\njSW6TQs5sxl20fdYrVK+Lux0jKkybrALnlskj/4i0QKBgQDrU0EJTnOtbpqN4uDi\n4CjRhJITdQ1JGSbthDBgXgoM/CBStnXWgHQ3BP357xV/CN8aoK6MFh8l/IDUwrZD\ncKi/mOihrNlQQYBB+m8WeNMS2T2BB3B1kVm/B+kp4fbVjSIfXEWt38FBVVq55M9a\npIY1rE7jWJyjb9jAIRb8Oh5BWQKBgQDTvY4+O53Bio1o3LYm7Y2lupdypOA7YNZ/\nTnC1ig3Q0D7PTo1M/3SkCfROrpkFgrCnsroZv7tMrJUTSJTzL+gv272C81laB4Us\nr18cFHFWPd9IoGwCKMG8MhAlIg7iEor5sapjMooCwwuxj9Nt6amoDngahW2ezt7O\nbj1yDM73uwKBgQDYWhGYGc2WbPKhci5px8cfYa/fPaV6SCqXAgpr/ulkqMSa5u+N\nx0mRcACEsb/krGZaF9KCLrByfyR+94kUldY/WLjAM6cT9zSQ9Er/sRP15055ezp0\njK6jSAWhIQOLsJbnmDDju6z0gSHJeMj+v/Y4EHPy5vwT8venJIT6XgCE+QKBgEqW\nZXsKqSG6WuHrjcbcu577wcnCxrJkBGtICHAKt58tHFMOirvq6P23+/WTj5ffV7db\nQC892Q7DZKgsUzvvTk09jN6KNpl+OK1rAYf0s4/7r6H30NRZ4xUWVZWfD7sXaRlY\nOntDHFaoun/L+GCphPgMUMaW5eyhVt9E+iQo2udtAoGAX9yLIcA9/YUDsJhrOxVo\nkrTCAJ+Wycu9/fSus1iuzLl7OPCioSslAy0vxsk9BBQAvBMdfSI4YjW9Or7fZHJF\nwNu2WydkrwoMIo6UOSWdWHfqNj86NHt9FUOHSrE2colv1B+GuMHHnqUdSHvEj6b+\nM3wdQrez96iMpBNSogcqPfo=\n-----END PRIVATE KEY-----\n",
      "client_email": "firebase-adminsdk-x0lt6@cmsc-23-project-2c90c.iam.gserviceaccount.com",
      "client_id": "112977413428388073149",
      "auth_uri": "https://accounts.google.com/o/oauth2/auth",
      "token_uri": "https://oauth2.googleapis.com/token",
      "auth_provider_x509_cert_url": "https://www.googleapis.com/oauth2/v1/certs",
      "client_x509_cert_url": "https://www.googleapis.com/robot/v1/metadata/x509/firebase-adminsdk-x0lt6%40cmsc-23-project-2c90c.iam.gserviceaccount.com",
      "universe_domain": "googleapis.com"
    });
  }

  static Future<String> getAccessToken() async {
    final ServiceAccountCredentials credentials = await getServiceAccountCredentials();
    final AuthClient authClient = await clientViaServiceAccount(credentials, ['https://www.googleapis.com/auth/firebase.messaging']);
    final AccessCredentials accessCredentials = await authClient.credentials;
    return accessCredentials.accessToken.data;
  }

  static Future<bool> sendNotification({
    required String title,
    required String body,
    required String token,
  }) async {
    final String accessToken = await getAccessToken();
    const String fcmEndpoint = 'https://fcm.googleapis.com/v1/projects/cmsc-23-project-2c90c/messages:send';

    try {
      final response = await http.post(
        Uri.parse(fcmEndpoint),
        headers: <String, String>{
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $accessToken',
        },
        body: jsonEncode(<String, dynamic>{
          'message': <String, dynamic>{
            'token': token,
            'notification': <String, dynamic>{
              'title': title,
              'body': body,
            },
          },
        }),
      );

      if (response.statusCode == 200) {
        print('Notification sent successfully');
        return true;
      } else {
        print('Failed to send notification. Status code: ${response.statusCode}');
        print('Response body: ${response.body}');
        return false;
      }
    } catch (e) {
      print('There was an error $e');
      return false;
    }
  }
}