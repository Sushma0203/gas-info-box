import 'dart:async';

/// Abstract [AbsFirebaseServices] : Contains methods related to
/// 1. Firebase crash analytics
/// 2. Notification & its actions redirection
/// 3. Deep, dynamic link & its redirection
abstract class AbsFirebaseServices {
  /// FUNC [initializeFirebaseCrashAnalytics] : initialize firebase crash analytics
  /// Crash analytics of particular devices are recorded on firebase crash analytics
  void initializeFirebaseCrashAnalytics();

  /// FUNC [initializeNotifications] : initialize notifications
  Future<void> initializeNotifications();

  /// FUNC [listenAndHandleLatestNotification] : Stream to latest firebase push notification, and made navigation or any actions based on latest notification
  Future<void> listenAndHandleLatestNotification();

  /// FUNC [initializeAllFirebaseServices] : Initialize firebase basic services such as:
  /// Firebase crash analytics
  /// Notification
  /// Dynamic, Deep link
  Future<void> initializeAllFirebaseServices();
}
