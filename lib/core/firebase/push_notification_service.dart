import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/feature/notification/service/notification_navigation_service.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

/// Defines a iOS/MacOS notification course_selection for text input actions.
const String darwinNotificationCategoryText = 'textCategory';

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

bool isLocalNotificationInitialized = false;

int notificationId = 0;

@pragma('vm:entry-point')
void onDidReceiveBackgroundNotificationResponse(
    NotificationResponse notificationResponse) async {
  String? encodedJson = notificationResponse.payload is String
      ? notificationResponse.payload
      : json.encode(notificationResponse.payload);
  if (encodedJson != null) {
    NotificationRedirectionService()
        .handleNotificationClick(payload: encodedJson);
  }
}

class NotificationService {
  Future<String> downloadAndSaveFile(String url, String fileName) async {
    // final Directory directory = await getTemporaryDirectory();
    // final String filePath = '${directory.path}/$fileName';
    // final http.Response response = await http.get(Uri.parse(url));
    // final File file = File(filePath);
    // await file.writeAsBytes(response.bodyBytes);

    if (url.isEmpty) return "";

    final http.Response response = await http.get(Uri.parse(url));

    final dir = await getTemporaryDirectory();
    var filename = '${dir.path}/image.png';

    final file = File(filename);
    await file.writeAsBytes(response.bodyBytes);
    return file.path;
  }

  void showNotification(
      {required RemoteMessage message, bool isScheduled = false}) async {
    log("Local Notification trigerred");
    log("Local Notification trigerred: ${message.data}");
    log("Local Notification trigerred: ${message.messageId}");

    String senderPicturePath = "";
    BigPictureStyleInformation? bigPictureStyleInformation;
    // to replace existing message notifiction to a new one
    notificationId = DateTime.now().millisecond;

    if (Platform.isAndroid) {
      // for chat to create message type notification
      if (message.data["image"] != null) {
        senderPicturePath = (message.data["image"] ?? '').isNotEmpty
            ? await downloadAndSaveFile(message.data["image"], 'userIcon.jpg')
            : '';
        bigPictureStyleInformation = BigPictureStyleInformation(
          FilePathAndroidBitmap(senderPicturePath),
          largeIcon: FilePathAndroidBitmap(senderPicturePath),
          hideExpandedLargeIcon:
              message.data['action'] == "conversation" ? true : false,
          contentTitle: message.data['title'] ?? message.notification?.title,
          htmlFormatContentTitle: true,
          summaryText: message.data['body'],
          htmlFormatSummaryText: true,
        );
      }
    }

    AndroidNotificationDetails otherAndroid = AndroidNotificationDetails(
      'General Notifications',
      'General Notifications',
      importance: Importance.max,
      priority: Priority.max,
      playSound: true,
      sound: const RawResourceAndroidNotificationSound('notification'),
      enableVibration: true,
      largeIcon: senderPicturePath.isNotEmpty
          ? FilePathAndroidBitmap(senderPicturePath)
          : null,
      styleInformation: (message.data['image'] ?? '').isNotEmpty
          ? bigPictureStyleInformation
          : null,
      color: AppColors.primaryColor.lightModeColor,
      enableLights: true,
    );

    late DarwinNotificationDetails darwinNotificationDetails;

    if (Platform.isIOS && (message.data['image'] ?? "").isNotEmpty) {
      String imageUrl =
          message.data['image'] ?? message.notification?.apple?.imageUrl ?? '';
      String imagePath = '';
      if (imageUrl.isNotEmpty) {
        imagePath = await downloadAndSaveFile(imageUrl, 'notification.png');
      }
      darwinNotificationDetails = DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
        interruptionLevel: InterruptionLevel.active,
        subtitle: message.data['title'],
        categoryIdentifier: message.data['action'] == "conversation"
            ? darwinNotificationCategoryText
            : null,
      );
    } else {
      String imageUrl = message.notification?.apple?.imageUrl ?? '';
      String imagePath = '';
      if (imageUrl.isNotEmpty) {
        imagePath = await downloadAndSaveFile(imageUrl, 'notification.png');
      }
      darwinNotificationDetails = DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
        sound: 'notification.mp3',
        interruptionLevel: InterruptionLevel.active,
        subtitle: message.data['title'],
        categoryIdentifier: message.data['action'] == "conversation"
            ? darwinNotificationCategoryText
            : null,
      );
    }

    final platformChannelSpecifics = NotificationDetails(
      android: otherAndroid,
      iOS: darwinNotificationDetails,
    );

    String? body = message.data['body'] ?? message.data['message'];
    RegExp exp = RegExp(r"<[^>]*>", multiLine: true, caseSensitive: true);
    String parsedstring1 = body != null ? body.replaceAll(exp, '') : "";

    Map<String, dynamic> payload = {}..addAll(message.data);
    payload.addAll({
      "title": message.data['title'],
    }); // for chat (to get name of sender)

    // do not show notification if notification is for chat and user is in chat screen

    flutterLocalNotificationsPlugin.show(
      id: notificationId,
      title: message.data['title'] ?? "-",
      body: parsedstring1,
      notificationDetails: platformChannelSpecifics,
      payload: json.encode(payload),
    );
    void showProgressNotification({
      required int progress,
      required int id,
      bool showProgress = true,
      String? notificationTitle,
      String? notificationBody,
      String? payload,
    }) {
      //show the notifications.
      var androidPlatformChannelSpecifics = AndroidNotificationDetails(
        'Progress Notification',
        'Progress Notification',
        channelDescription: 'This notification is triggered when downloading',
        channelShowBadge: false,
        importance: Importance.max,
        priority: Priority.high,
        onlyAlertOnce: true,
        // ongoing: showProgress,
        showProgress: showProgress,
        maxProgress: 100,
        progress: progress,
      );

      var iosPlatformChannelSpecifics = const DarwinNotificationDetails(
          categoryIdentifier: "Progress Notification");

      var platformChannelSpecifics = NotificationDetails(
        android: androidPlatformChannelSpecifics,
        iOS: iosPlatformChannelSpecifics,
      );

      if (Platform.isAndroid) {
        flutterLocalNotificationsPlugin.show(
          id: id,
          title: notificationTitle,
          body: notificationBody,
          notificationDetails: platformChannelSpecifics,
          payload: payload,
        );
      }
    }
  }

  Future<void> initializeLocalNotifications() async {
    if (!isLocalNotificationInitialized) {
      // tz.initializeTimeZones();
      const AndroidInitializationSettings initializationSettingsAndroid =
          AndroidInitializationSettings('@mipmap/ic_launcher');

      final List<DarwinNotificationCategory> darwinNotificationCategories =
          <DarwinNotificationCategory>[
        DarwinNotificationCategory(
          darwinNotificationCategoryText,
          actions: <DarwinNotificationAction>[
            DarwinNotificationAction.text(
              "",
              'Reply',
              buttonTitle: 'Reply',
              placeholder: 'Reply...',
            ),
          ],
        ),
      ];

      final DarwinInitializationSettings initializationSettingsIOS =
          DarwinInitializationSettings(
        requestAlertPermission: true,
        requestBadgePermission: true,
        requestSoundPermission: true,
        defaultPresentAlert: true,
        notificationCategories: darwinNotificationCategories,
      );

      const DarwinInitializationSettings initializationSettingsMacOS =
          DarwinInitializationSettings();

      final InitializationSettings initializationSettings =
          InitializationSettings(
              android: initializationSettingsAndroid,
              iOS: initializationSettingsIOS,
              macOS: initializationSettingsMacOS);

      await flutterLocalNotificationsPlugin
          .resolvePlatformSpecificImplementation<
              IOSFlutterLocalNotificationsPlugin>()
          ?.requestPermissions(
            alert: true,
            badge: true,
            sound: true,
          );

      await flutterLocalNotificationsPlugin.initialize(
        settings: initializationSettings,
        onDidReceiveNotificationResponse:
            onDidReceiveBackgroundNotificationResponse,
        onDidReceiveBackgroundNotificationResponse:
            onDidReceiveBackgroundNotificationResponse,
      );

      isLocalNotificationInitialized = true;
    }
  }
}
