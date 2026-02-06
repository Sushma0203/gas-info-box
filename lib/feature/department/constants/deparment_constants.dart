import 'package:gas_flutter/core/app_template/model/tab_bar_model.dart';

class DepartmentConstants {
  static const String service = 'सेवा';
  static const String serviceslug = 'serviceSlug';

  static const String news = 'समाचार';
  static const String notice = 'सूचना';
  static const String newsSlug = 'newsSlug';
  static const String noticeSlug = 'noticeslug';

  static List<TabBarModel> get tabList => <TabBarModel>[
        TabBarModel(
          title: service,
          slug: serviceslug,
          rank: 0,
        ),
        TabBarModel(
          title: news,
          slug: newsSlug,
          rank: 1,
        ),
        TabBarModel(
          title: notice,
          slug: noticeSlug,
          rank: 2,
        ),
      ];

  static int getIndexBySlug({required String slug}) =>
      tabList.indexWhere((TabBarModel element) => element.slug == slug);

  static String getSlugByIndex({required int index}) => tabList[index].slug;
}
