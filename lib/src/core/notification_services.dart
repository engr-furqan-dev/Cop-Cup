// import 'dart:convert';
// import 'dart:io';
// import 'dart:math';

// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter_application_copcup/src/models/notification_model.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:googleapis_auth/auth_io.dart' as auth;
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;

// class LocalNotificationService {
//   static final FlutterLocalNotificationsPlugin _notificationsPlugin =
//       FlutterLocalNotificationsPlugin();

//   static void initialize() {
//     const InitializationSettings initializationSettings =
//         InitializationSettings(
//             android: AndroidInitializationSettings("@mipmap/ic_launcher"));

//     _notificationsPlugin.initialize(
//       initializationSettings,
//     );
//   }

//   static void createAndDisplayChatNotification(RemoteMessage message) async {
//     try {
//       final id = DateTime.now().millisecondsSinceEpoch ~/ 1000;
//       const NotificationDetails notificationDetails = NotificationDetails(
//         android: AndroidNotificationDetails(
//             "pushnotificationapp", "pushnotificationappchannel",
//             importance: Importance.max,
//             priority: Priority.high,
//             icon: '@mipmap/ic_launcher'),
//       );

//       await _notificationsPlugin.show(
//         id,
//         message.notification!.title,
//         message.notification!.body,
//         notificationDetails,
//       );
//     } on Exception catch (e) {
//       print(e);
//     }
//   }

//   Future<void> requestPermission() async {
//     NotificationSettings settings =
//         await FirebaseMessaging.instance.requestPermission();

//     if (settings.authorizationStatus == AuthorizationStatus.authorized) {
//       // print('User granted permission');
//     } else if (settings.authorizationStatus == AuthorizationStatus.denied) {
//       // print('User declined or has not accepted permission');
//     }
//   }

//   Future<void> enableAutoInit() async {
//     if (Platform.isAndroid) {
//       await FirebaseMessaging.instance.setAutoInitEnabled(true);
//     }
//   }

//   static Future<String> getAccessToken() async {
//     // print('Fetching access token...');

//     final Map<String, dynamic> serviceToken = {
//       "type": "service_account",
//       "project_id": "pet-intagram",
//       "private_key_id": "8456263fe1304a725ec81d0653d5ac89c767ab68",
//       "private_key":
//           "-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQCv7PXLHt42dIfS\nq53oGdhR+Ew/ysUek+JHTQGmbf1bqYrZk/wUP5Kq06xkEy5cf7p8uZXCSifIwC1i\n8sP+TE4xDHqjsRSi8DBVmCX74ePGQz1GkpnfX++hz1/f/Umvzu14GwCFUxskUD/j\nVGS2DpvUhgOhPt25ygjIs2qrLdSF75A0ZqZdMRQq4aLr3thtLvOGGGWQycNfpehK\ne5w3cjE43RcLkDb7K51WhjTpAzbMiHbFtPXElJLeImZl0Mqi03AY+sWoOA+Lwcup\nKFng+e39Pcw5nzUaKOrgtMz0WdWrTdkeLO9aYJJak+qMwKiaxVl8+2XYimvPGgpA\nk1mhHfibAgMBAAECggEARudUmxRqT/1AXqafYlPETSkrJgzFzJCiwsTlFNxAoChh\nV1be4pRKuwHL+ZuHdG1gTnOHycIUbcMSp84bMwsy+m7CoOW2YQM4H89OA8ojgJ1J\n/X8JeC9Ux9zqEb8may6Vo/ISECoSBt03GprBamTR5mJK5TqOp5onVyiEpdA3VvEt\nKAfSLvEb+0JcisHS/0tWMyv1yO8yRGciDp5mcv4pZZY6y8tSJU8Nh6873VO6Btbb\nvJcQC7RiZsHSw28IWNwO9xBqkxfGIFyHuLn3X7V4kJoLfwh94gK0n3AKry9i3QUb\ntcm0s9E+j8KBtn+nYE1NsF3x4bG82vKD3NnaKZjXYQKBgQD2odC2P5mt50rgNq92\nEEYJPrh7C41nX3WIdzGgJ7mCcy5RBDkItv3Cujr2oZ12r1Wy96Y+836y17+fW0dq\nbd+dwe6Q1YmhVNyydLE958dg1GO5C/KvcKUacmrqlxMPNHB41rllWJRuTxi7nqpA\nXOYfxD0MsXqYtX3mbDaZ29jNuwKBgQC2m50wus1/BgbZw49FCx7bKf3ldlWhHQ/7\n5zEksP2YD7gBnqppVn/8Umd/90cNarsNn+fzGTWRI+kPZjSmfVGab3BUDi6erFYc\ngySpxoxq/pk0j9H5DiVum6GP1azBD9p8Uu6tHHwiaCfSlGJnStQVp/Du7UCtPcHu\nU3nPe1lioQKBgE2hz8WeLWydEmeTLxXVt4XvdTheAYuZc7CZ/EfyWSVjxh+AWceR\nej0SS78YTi1usWYdJ/pGwQngeZPaspcgsLPCuKpkXOcohDO0IZpf29Vx5VX5GdH5\nfi7d9yOSnFA77G9M/5yUDlzOjvV30xVhaJp1NdZKA1IQRuoCBAnYNt1DAoGBALZX\n2bUpM75dpEWbU9sb6anr2o5hhcwmGyntiFMdMX3AZHupln0tVQv+tT9BCwBIzZQj\nUxia2bSe6UDpTDXb+bp/AOnOZ5smd65s/hVSIDFPHmkwG/nYuGQkoEXilmkKjZ+L\nqK3QPdyVqP5MEZ8XR4SAeMP8wZK8koSLcp1OjMlBAoGAL5XAdeuUTI7k+hfrArJc\n2cgkoRKd56u223H8U1Gp2w9D8V6/w9HRp9wEXStsPjuWB9Hu3vL4oWsTbNmAD1uH\nsMevs1FfvFx4Du/a+wfeilqh3H5T1Lb5cu3VSGfHPUruM53sZfSOCslGqShn4LMa\n0XlXuldpAk12BDm+S5Mr6Ho=\n-----END PRIVATE KEY-----\n",
//       "client_email":
//           "firebase-adminsdk-1dbip@pet-intagram.iam.gserviceaccount.com",
//       "client_id": "106625663482992419943",
//       "auth_uri": "https://accounts.google.com/o/oauth2/auth",
//       "token_uri": "https://oauth2.googleapis.com/token",
//       "auth_provider_x509_cert_url":
//           "https://www.googleapis.com/oauth2/v1/certs",
//       "client_x509_cert_url":
//           "https://www.googleapis.com/robot/v1/metadata/x509/firebase-adminsdk-1dbip%40pet-intagram.iam.gserviceaccount.com",
//       "universe_domain": "googleapis.com"
//     };

//     List<String> scopes = [
//       'https://www.googleapis.com/auth/userinfo.email',
//       'https://www.googleapis.com/auth/firebase.database',
//       'https://www.googleapis.com/auth/firebase.messaging'
//     ];

//     try {
//       http.Client client = await auth.clientViaServiceAccount(
//           auth.ServiceAccountCredentials.fromJson(serviceToken), scopes);

//       auth.AccessCredentials credentials =
//           await auth.obtainAccessCredentialsViaServiceAccount(
//               auth.ServiceAccountCredentials.fromJson(serviceToken),
//               scopes,
//               client);

//       client.close();
//       // print(
//       //     'Access token fetched successfully: ${credentials.accessToken.data}');
//       return credentials.accessToken.data;
//     } catch (e) {
//       // print('Error fetching access token: $e');
//       throw Exception('Failed to fetch access token');
//     }
//   }

//   static Future<void> sendNotification(
//     String deviceToken,
//     BuildContext context,
//     String title,
//     String userMessage,
//   ) async {
//     // print('Preparing to send notification...');
//     final String serverAccessTokenKey = await getAccessToken();
//     // print('Server access token: $serverAccessTokenKey');

//     String endpointFirebaseCloudMessaging =
//         'https://fcm.googleapis.com/v1/projects/pet-intagram/messages:send';

//     final MessageModel message = MessageModel(
//       token: deviceToken,
//       notification: NotificationModel(
//         title: title,
//         body: userMessage,
//       ),
//     );

//     try {
//       final http.Response response = await http.post(
//         Uri.parse(endpointFirebaseCloudMessaging),
//         headers: <String, String>{
//           'Content-Type': 'application/json',
//           'Authorization': 'Bearer $serverAccessTokenKey'
//         },
//         body: jsonEncode({
//           'message': message.toJson(),
//         }),
//       );

//       if (response.statusCode == 200) {
//         // print('Notification sent successfully: ${response.body}');
//       } else {
//         // print('Error sending notification: ${response.body}');
//         throw Exception('Failed to send notification');
//       }
//     } catch (e) {
//       // print('Exception occurred while sending notification: $e');
//       throw Exception('Failed to send notification');
//     }
//   }
// }

// int generateRandomId() {
//   final Random random = Random();
//   return random.nextInt(1000000);
// }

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
      "project_id": "goshop-21a8f",
      "private_key_id": "5f04445695d43714f6264ef25b8760580eecc3e1",
      "private_key":
          "-----BEGIN PRIVATE KEY-----\nMIIEuwIBADANBgkqhkiG9w0BAQEFAASCBKUwggShAgEAAoIBAQC7a8I4DPmAaXR4\niGESCs3QpfkbORrItIeDyCDsjrf2YrLN9TeO5q6Dz+c/T3iVyeZQh6y4tb/5NWor\npQMJLbaHZ5ByM8ZmAoVLTsoPBo5w2DvtTrli6G6F9L7Wp1RXLEpEMQIJtQu+U9NX\n1lBmRGwGpm/SP933IQ5/rs8By0rYgaRnC/gGDsoEgWd71iyJpJsFS8FjXvpuXh4X\nqKkLlwhNOfEtS8sXwjHNGUgq2TPuo7gwlBIfPdB0ptv2iInTE6JSOwLsJ2+p8eWm\nRQiXR5Q/JVdZNR/NE6Oigr3rG8ROkTPrMJI5gp4RE1cCoLmvOgYO7yj2ZwCFqsDe\n47qbDWBdAgMBAAECgf8DqRciAR7eYzDjKca7k3pxmMxEu9jKEryS1lXOSPtO1J6p\nZyCuqdK+wFDD68lvI4JcEEpPUT1uoJxyPcbRZxMpkdxAXsKBO4te7SsFIBuoGJET\nEXaNd/ywoRcZGiuLiFHrAwoHJoIUNY7rKERpuuxhNN76PEUZjou58rAYWOAdWmI8\nfd9Z9++q65fr4k4ipXBmsPa34vU0rz8dTH3BYRUx+aV8F6k31+hpsfwLnn2KDH2B\nEc5lr+c+Tbwh9A7T5yl8MYYmCyEqqxtWUk00hTbs0qi3cXuDhhs7vp8w006P61ld\nV1nuS02wUSEvHv8ZX8CxkHheudme6NKUO1Uyis0CgYEA99IYznv3UOeZtpdEwsGJ\nwwZFCdMgbWVEU23okYLdoXaHKyb1w4SYMOeyPrq+IoR2hxPY2su6CweUvFMP0JUd\nl6TVzMYcfZE0XeMbniIHNuARAtY47uLmVF+IU+oIVyo85Bm3pc0lxbdfbIpRzNnk\n1g9Kj9qa8Q4hgvQAUgtav5sCgYEAwZtT/l8IvvENhcwfaMqXCMUnPDGCVRtpCCdt\n4Y9bSW1Ue0boKt+9Jvm5FreZPIHFSAARuQcN/C9Gb7Nu96Zc9s5kvjwv51ZJIROi\nT35eE10pn0qLmYNz9UqbbVCTjH8lp64hEbG3P6BW0NHfR/WP+VXPaUTz/bcMJOgb\nH2Ll62cCgYB8yh3VtBTId6cui6ODUoO1Ye3X0amNjKXIQRsQUs6ZpJ7R+u9cgeNF\nFRbrgYuGxB8PS84x9s57CVk7L7RR+xSIrOdAEy57iGfPMzJQAaCSYGgQfqDyoe0L\n5YM3hiym/8zjq5OPeOshUYJKnKguODaEF/Ua1SCaa9wyHf4fUjpjKwKBgQCX+IgW\n7Jwd3XOC6fZhuFyT2sXwfuBSU+C/MMwUuQWr/nDJD6CgPt3oIS+DQHy9PRQRb1R6\nC6qToLxGY++f32uro9j6Zp4nldhzaUkH4yaPRpqsWcR4rPGxwm18gjo/l3KES6/T\nhs9T11UuNv9wKbZovk2/0QtAxZV3xuW7XlMh0wKBgDJLH/eREHDy3sr8xNXdaUIV\nMge0bpFZoBGPkJoA9Rf8Mk1dfGyqbAtpBZTq2Ngbg5AtLUr4Bxz6nG8p+TmAW7Od\nSfaNGGgjjW62xENyoKBOHojzLvSLrHExM06xGNspkGvV4nQZMBRY3OtY1Za2EwSE\nmp56czxSpH4Z7kTw0ohP\n-----END PRIVATE KEY-----\n",
      "client_email":
          "firebase-adminsdk-mhij1@goshop-21a8f.iam.gserviceaccount.com",
      "client_id": "102843704395178833936",
      "auth_uri": "https://accounts.google.com/o/oauth2/auth",
      "token_uri": "https://oauth2.googleapis.com/token",
      "auth_provider_x509_cert_url":
          "https://www.googleapis.com/oauth2/v1/certs",
      "client_x509_cert_url":
          "https://www.googleapis.com/robot/v1/metadata/x509/firebase-adminsdk-mhij1%40goshop-21a8f.iam.gserviceaccount.com",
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
        'https://fcm.googleapis.com/v1/projects/goshop-21a8f/messages:send';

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

    const url =
        'https://fcm.googleapis.com/v1/projects/app-structure-d1065/messages:send';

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
