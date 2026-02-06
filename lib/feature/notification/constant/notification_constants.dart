import 'package:gas_flutter/core/app_template/model/tab_bar_model.dart';

class NotificationConstants {
  NotificationConstants._();
  static const String sms = 'Sms';
  static const String all = 'All';
  static const String push = 'Push';
  static const String redirectToUrl = 'redirect_to_url';

  static const String seen = 'seen';
  static const String unseen = 'unseen';

  static List<TabBarModel> get notificationType => <TabBarModel>[
        TabBarModel(
          title: all,
          slug: all,
          rank: 0,
        ),
        TabBarModel(
          title: sms,
          slug: sms,
          rank: 1,
        ),
        TabBarModel(
          title: push,
          slug: push,
          rank: 2,
        ),
      ];

  static int getIndexBySlug({required String slug}) => notificationType
      .indexWhere((TabBarModel element) => element.slug == slug);

  static String getSlugByIndex({required int index}) =>
      notificationType[index].slug;
}

class NotificationPageNavigatorKey {
  NotificationPageNavigatorKey._();

  static const String complaintDetailPage = "complaint_page";
  static const String emergencyAlertPage = "emergency_page";
  static const String suggestionPage = "suggestion_page";
  static const String planningPage = "planning_page";
  static const String articlePage = "article_page";
}
