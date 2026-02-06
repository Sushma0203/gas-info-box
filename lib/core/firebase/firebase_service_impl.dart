import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:gas_flutter/core/firebase/abs_firebase_services.dart';
import 'package:gas_flutter/core/firebase/push_notification_service.dart';
import 'package:gas_flutter/feature/notification/service/notification_navigation_service.dart';

@pragma('vm:entry-point')
Future<void> firebaseBackgroundMessagingHandler(RemoteMessage message) async {
  log("${message.data}");
  if (message.notification != null) {
    await NotificationService().initializeLocalNotifications();
  }
}

class AbsFirebaseServicesImpl implements AbsFirebaseServices {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  final NotificationRedirectionService _noticationNavigationService =
      NotificationRedirectionService();

  @override
  void initializeFirebaseCrashAnalytics() {
    if (kDebugMode) {
      // Force disable Crashlytics collection while doing every day development.
      // Temporarily toggle this to true if you want to test crash reporting in your app.
      unawaited(
          FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(false));
    } else {
      unawaited(
          FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(true));
      FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterError;
    }
  }

  @override
  Future<void> initializeNotifications() async {
    await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
    await NotificationService().initializeLocalNotifications();
    FirebaseMessaging.onBackgroundMessage(firebaseBackgroundMessagingHandler);
  }

  @override
  Future<void> listenAndHandleLatestNotification() async {
    FirebaseMessaging.onMessage.listen((value) {
      value.data.addAll({
        "title": value.notification?.title ?? "",
        "body": value.notification?.body ?? "",
        "image": Platform.isAndroid
            ? value.notification?.android?.imageUrl
            : value.notification?.apple?.imageUrl ?? "",
      });
      log('Foreground message received: ${value.notification.toString()}');
      NotificationService().showNotification(message: value);
    });

    final NotificationAppLaunchDetails? notificationAppLaunchDetails =
        await flutterLocalNotificationsPlugin.getNotificationAppLaunchDetails();

    if (notificationAppLaunchDetails?.didNotificationLaunchApp ?? false) {
      final payload = json.decode(
          notificationAppLaunchDetails?.notificationResponse?.payload ?? "");
      _noticationNavigationService.handleNotificationClick(
        payload: json.encode(payload),
      );
    }

    FirebaseMessaging.onMessageOpenedApp.listen((event) {
      log('Notification opened from background: $event');

      _noticationNavigationService.handleNotificationClick(
        payload: json.encode(
          event.data,
        ),
      );
    });

    RemoteMessage? initialMessage = await _messaging.getInitialMessage();
    if (initialMessage != null) {
      log('Notification opened from terminated state: $initialMessage');
      _noticationNavigationService.handleNotificationClick(
        payload: json.encode(
          initialMessage.data,
        ),
      );
    }
  }

  @override
  Future<void> initializeAllFirebaseServices() async {
    if (Platform.isIOS) {
      // await Firebase.initializeApp(
      //   options: FirebaseOptions(
      //     apiKey: EnvironmentConfig.firebaseAPIKey,
      //     appId: "1:879818919829:ios:a970eab06f4204e50af09c",
      //     messagingSenderId: EnvironmentConfig.firebaseMessageSenderId,
      //     projectId: "ambition-guru-admin-live",
      //   ),
      // );
    } else {
      // await Firebase.initializeApp();
    }
    initializeFirebaseCrashAnalytics();
    await initializeNotifications();

    listenAndHandleLatestNotification();
  }
}

AbsFirebaseServicesImpl absFirebaseServicesImpl = AbsFirebaseServicesImpl();
