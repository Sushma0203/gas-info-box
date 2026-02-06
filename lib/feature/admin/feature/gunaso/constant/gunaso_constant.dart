import 'package:gas_flutter/core/app_template/model/tab_bar_model.dart';

class GunasoConstant {
  GunasoConstant._();
  static const String pendingStatus = 'Pending';
  static const String pendingSlug = 'pending';

  static const String ongoing = 'Forwarded';
  static const String ongoingSlug = 'forward';

  static const String completed = 'Completed';
  static const String completedSlug = 'completed';
  static const String adminRole = 'gunaso_administrator';

  static List<TabBarModel> get statusType => <TabBarModel>[
        TabBarModel(
          title: pendingStatus,
          slug: pendingSlug,
          rank: 0,
        ),
        TabBarModel(
          title: ongoing,
          slug: ongoingSlug,
          rank: 1,
        ),
        TabBarModel(
          title: completed,
          slug: completedSlug,
          rank: 2,
        ),
      ];

  static int getIndexBySlug({required String slug}) =>
      statusType.indexWhere((TabBarModel element) => element.slug == slug);

  static String getSlugByIndex({required int index}) => statusType[index].slug;
}
