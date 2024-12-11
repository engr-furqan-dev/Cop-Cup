import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:developer' as dev;
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:http/http.dart' as http;
import 'package:googleapis_auth/auth_io.dart' as auth;
import '/src/models/notification_model.dart';

class NotificationService {
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  /// [Request] - [Notification] - [Permission] from device
  Future<void> requestPermission() async {
    NotificationSettings settings =
        await FirebaseMessaging.instance.requestPermission(
      alert: true,
      announcement: true,
      badge: true,
      carPlay: true,
      provisional: true,
      criticalAlert: true,
      sound: true,
    );

    /// Granted - Permission
    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      dev.log('Permisson Granted');

      /// Granted  Provisonal  (Access)  Permission
    } else if (settings.authorizationStatus ==
        AuthorizationStatus.provisional) {
      dev.log('User granted provisoanl permissions');

      /// Permission Denied
    } else {
      dev.log('User declined or has not accepted permission');
    }
  }

  /// Initializing [Flutter] - [Local] - [Notifications] - [Plugin]
  Future<void> initialize() async {
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    // const DarwinInitializationSettings iOSInitializationSettings =
    //     DarwinInitializationSettings();

    const InitializationSettings initializationSettings =
        InitializationSettings(
      android: initializationSettingsAndroid,
      // iOS: iOSInitializationSettings(),
    );

    await flutterLocalNotificationsPlugin.initialize(initializationSettings);

    /// Foreground Notification Handling
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      dev.log(
          'Received message while in foreground: ${message.notification?.title}');
      _showNotification(message);
    });

    /// Background - Notification Handling in [main.dart]

    /// OnTap - Notification Handling
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      dev.log('Message Tapped! ${message.notification?.title}');
      _showNotification(message);
    });
  }

  /// Show [Notification]s on Device
  Future<void> _showNotification(RemoteMessage message) async {
    int notificationId = generateRandomId();
    const AndroidNotificationDetails androidPlatformChannelSpecifics =
        AndroidNotificationDetails(
      'your_channel_id',
      'your_channel_name',
      importance: Importance.max,
      priority: Priority.high,
      showWhen: true,
      playSound: true, // Enable sound
      // sound: RawResourceAndroidNotificationSound('notification_sound'), // Uncomment for custom sound
    );

    const NotificationDetails platformChannelSpecifics =
        NotificationDetails(android: androidPlatformChannelSpecifics);

    await flutterLocalNotificationsPlugin.show(
      notificationId,
      message.notification?.title,
      message.notification?.body,
      platformChannelSpecifics,
      payload: 'item x',
    );
  }

  /// Enable [AutoInit] - [Notifications] for Platforms
  Future<void> enableAutoInit() async {
    if (Platform.isAndroid) {
      await FirebaseMessaging.instance.setAutoInitEnabled(true);
    }
  }

  /// Generate [Access] - [Token] for Notification request
  static Future<String> getAccessToken() async {
    // dev.log('Fetching access token...');

    final Map<String, dynamic> serviceToken = {
      "type": "service_account",
      "project_id": "cop-cup",
      "private_key_id": "99f925a23940c2def3a8113598cf8305266891d2",
      "private_key":
          "-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQCcxhK3SfRLmtjF\n6o1bCFDMTAPuahElAhf5VGbSJgmbaVzEM1CV7wesNcM5lzVJ4ftdkMCPzMSKRUJT\n0W52WNGXLSAYYP7hOEPpjFYww/iBg0kqILc0Z8qXf2GpI1iZFi3O375R9UeidnuO\n3e5v2nVttxUMRfLD4Iu7Wzt9j/LSs/Rltng6lWfTq7iqbeVdGZE2EYUO2XsbRcGm\nOEc7LEPudPU98UQPZhfMpyj3/s6JR2LGNaDZXGlAAbSWEbck1PN2WXY0POkU6ZRm\nD4p9aw5lQINvgn5EB23F67dHMI6F0vkRDxq7lZYj1tekQJtnXLRPmdJnu6rLcdvm\nP7YPK7SXAgMBAAECggEALs6Yoe7LqJMX66eHAsntzcFYXyN98O26GLARbub6cVM4\n5j9n7QwL32fB3Pz/ZQq6kQn55DU/7QSWtA3QjDcihJ9teLnk/3tcE2vaA/9Ov+Rh\nwNk5ucTPYQIgN26dMj/D94MoALJZ6/CyHUq3uN+htds2xo5P2Bm/vnWTwn5rAmtO\nD1sChKzqR9kthaCb+LaV3lg9KOkscrS7WVsRisEcYQDUFluEcoPNof0g0y1CSxRL\neL1SQmaO50u7/KJpQ1Do4JQp2qmOXc+AWDd7Bq2W9XvnUpDm1LVc8V92y3mXc9yT\nRF1l3avDMuTaujtjsbCmpFBGMtJgCH+IFXONrYuzWQKBgQDbBcKpLu1hSUg9K2rv\nNBfPe6zgjp78DonvvZMx5TeOHxMFVvPgrTKtcjC/IQzCjbJscwkQx4dIl6HOVoXv\nHDexm7rN90ycubwZHnyh/bWTUYxNW2/osEtNmPJu9bqGs5+bR8GPwqBjER97jpt5\nrAH3NiAtaA3ydyTGV7Jhi3NJqwKBgQC3PeVQbhAaeC8Nj2Pcg0Yl/GjqCVLTkbJI\nE1fXVigc0COArdxDk+n20WEdyF6hs/uNyg0cU2Uk31eTI3osM92BrkezQaStO5wI\nc5nuRDlxdbZfXO4nwukY7lbCmFdP4LJPvFd/Bs4EUWxv1tFXToYAKiumB/Pp4JKF\nwlBtCAAMxQKBgGqrPYkEL9xHwoT4FlZ1ens0cpfTHh8IPamjHIMabZosDCl3lcMA\n10Od75vGTt6aACHNTMb9RifWoZlKjmRLy9wWSj5xiMBzvOZG8NA8LiiXeMtcEv6y\njZo3OStNRhDAfqUzp1OKqG5XMowMgjAZ08NAex9iJBjIagKnR1s2fWmNAoGAQETb\nSwxvZXlFt5HVSqBYWDZhbcR7Ym01hIYURxiW1RRDf3x7RtB4PPNPBq0iU8DWt/Jo\nCslNLlOPWbIVxa8jP7qqtzqM0Z2YqnYxRRp0s1C/+E6V0ShRrUba80GPThrXL5Q1\nc/4k/+q3B7rmjaKi6SfhS0h6ykrT2Uo//x3RNqkCgYEAoJKfJxiJi88Aej4ALpDX\n89564+qZ3H+J7fMK293LBMhgxWTA5RmK3Egw82DBJd8QY8UcdwAkBAirILYKHOoJ\nmbRUCHaBITugWcvCgj3IkIHTkv20bzcDGprEIoAavY+ZGLTwqdkqrYzj3WIVWNYj\nJG7zH1aybfR8kxtrGAekuME=\n-----END PRIVATE KEY-----\n",
      "client_email": "firebase-adminsdk-ju94r@cop-cup.iam.gserviceaccount.com",
      "client_id": "110066735937973552897",
      "auth_uri": "https://accounts.google.com/o/oauth2/auth",
      "token_uri": "https://oauth2.googleapis.com/token",
      "auth_provider_x509_cert_url":
          "https://www.googleapis.com/oauth2/v1/certs",
      "client_x509_cert_url":
          "https://www.googleapis.com/robot/v1/metadata/x509/firebase-adminsdk-ju94r%40cop-cup.iam.gserviceaccount.com",
      "universe_domain": "googleapis.com"
    };

    List<String> scopes = [
      'https://www.googleapis.com/auth/userinfo.email',
      'https://www.googleapis.com/auth/firebase.database',
      'https://www.googleapis.com/auth/firebase.messaging'
    ];

    try {
      http.Client client = await auth.clientViaServiceAccount(
          auth.ServiceAccountCredentials.fromJson(serviceToken), scopes);

      auth.AccessCredentials credentials =
          await auth.obtainAccessCredentialsViaServiceAccount(
              auth.ServiceAccountCredentials.fromJson(serviceToken),
              scopes,
              client);

      client.close();
      dev.log(
          'Access token fetched successfully: ${credentials.accessToken.data}');
      return credentials.accessToken.data;
    } catch (e) {
      dev.log('Error fetching access token: $e');
      throw Exception('Failed to fetch access token');
    }
  }

  /// [Send] - [Notification]
  static Future<void> sendNotification(
    String deviceToken,
    BuildContext context,
    String title,
    String userMessage,
  ) async {
    dev.log('Preparing to send notification...');
    final String serverAccessTokenKey = await getAccessToken();
    dev.log('Server access token: $serverAccessTokenKey');

    String endpointFirebaseCloudMessaging =
        'https://fcm.googleapis.com/v1/projects/cop-cup/messages:send';

    final MessageModel message = MessageModel(
      token: deviceToken,
      notification: NotificationModel(
        title: title,
        body: userMessage,
      ),
    );

    try {
      final http.Response response = await http.post(
        Uri.parse(endpointFirebaseCloudMessaging),
        headers: <String, String>{
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $serverAccessTokenKey'
        },
        body: jsonEncode({
          'message': message.toJson(),
        }),
      );

      if (response.statusCode == 200) {
        dev.log('Notification sent successfully: ${response.body}');
      } else {
        dev.log('Error sending notification: ${response.body}');
        throw Exception('Failed to send notification');
      }
    } catch (e) {
      dev.log('Exception occurred while sending notification: $e');
      throw Exception('Failed to send notification');
    }
  }

  /// [Send] - [Notification] to [Topic]
  Future<void> sendNotificationToTopic(
      {required String notificationTopic, String? title, String? body}) async {
    dev.log('Preparing to send notification...');
    final String serverAccessTokenKey = await getAccessToken();
    dev.log('Server access token: $serverAccessTokenKey');

    const url = 'https://fcm.googleapis.com/v1/projects/cop-cup/messages:send';

    final headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $serverAccessTokenKey',
    };

    final data = {
      "message": {
        "topic": notificationTopic,
        "notification": {"title": title ?? "Notification", "body": body ?? ""},
        "data": {"key1": "value1", "key2": "value2"}
      }
    };

    try {
      final response = await http.post(
        Uri.parse(url),
        headers: headers,
        body: jsonEncode(data),
      );

      if (response.statusCode == 200) {
        dev.log('Notification sent successfully: ${response.body}');
      } else {
        dev.log('Error sending notification: ${response.body}');
        throw Exception('Failed to send notification');
      }
    } catch (e) {
      dev.log('Exception occurred while sending notification: $e');
      throw Exception('Failed to send notification');
    }
  }
}

int generateRandomId() {
  final Random random = Random();
  return random.nextInt(1000000);
}
