import 'package:gas_flutter/core/app_template/model/tab_bar_model.dart';

class HealthConstants {
  HealthConstants._();
  static const String employeeSlug = 'employeeSlug';
  static const String serviceSlug = 'serviceSlug';

  static List<TabBarModel> get list => <TabBarModel>[
        TabBarModel(
          title: 'Employee',
          slug: employeeSlug,
          rank: 0,
        ),
        TabBarModel(
          title: 'Service',
          slug: serviceSlug,
          rank: 1,
        ),
      ];

  static int getIndexBySlug({required String slug}) =>
      list.indexWhere((TabBarModel element) => element.slug == slug);

  static String getSlugByIndex({required int index}) => list[index].slug;
}
