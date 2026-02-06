import 'package:gas_flutter/core/app_template/model/tab_bar_model.dart';

class MunicipalityServiceConstants {
  MunicipalityServiceConstants._();
  static const String departmentSlug = 'deparmentSlug';
  static const String emergencyAlertSlug = 'emergencyAlertSlug';
  static const String touristSlug = 'touristSlug';
  static const String healthSlug = 'healthSlug';

  static List<TabBarModel> get servicesList => <TabBarModel>[
        TabBarModel(
          title: 'विभाग',
          slug: departmentSlug,
          rank: 0,
        ),
        TabBarModel(
          title: 'आपतकालीन अलर्ट',
          slug: emergencyAlertSlug,
          rank: 1,
        ),
        TabBarModel(
          title: 'पर्यटक',
          slug: touristSlug,
          rank: 2,
        ),
        TabBarModel(
          title: 'स्वास्थ्य',
          slug: healthSlug,
          rank: 3,
        ),
      ];

  static int getIndexBySlug({required String slug}) =>
      servicesList.indexWhere((TabBarModel element) => element.slug == slug);

  static String getSlugByIndex({required int index}) =>
      servicesList[index].slug;
}
