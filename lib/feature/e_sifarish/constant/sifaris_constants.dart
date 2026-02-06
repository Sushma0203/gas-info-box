import 'package:gas_flutter/core/app_template/model/tab_bar_model.dart';

class SifarisConstants {
  static const String allStatus = 'All';
  static const String allStatusSlug = 'all';
  static const String pendingStatus = 'Pending';
  static const String pendingSlug = 'pending';

  static const String incomplete = 'In Complete';
  static const String incompleteSlug = 'incomplete';

  static const String approved = 'Approved';
  static const String approvedSlug = 'approved';

  static const String paid = 'Paid';
  static const String paidSlug = 'paid';

  static List<TabBarModel> get statusType => <TabBarModel>[
        TabBarModel(
          title: pendingStatus,
          slug: pendingSlug,
          rank: 0,
        ),
        TabBarModel(
          title: approved,
          slug: approvedSlug,
          rank: 1,
        ),
        TabBarModel(
          title: incomplete,
          slug: incompleteSlug,
          rank: 2,
        ),
        TabBarModel(
          title: paid,
          slug: paidSlug,
          rank: 3,
        ),
      ];

  static int getIndexBySlug({required String slug}) =>
      statusType.indexWhere((TabBarModel element) => element.slug == slug);

  static String getSlugByIndex({required int index}) => statusType[index].slug;
}
