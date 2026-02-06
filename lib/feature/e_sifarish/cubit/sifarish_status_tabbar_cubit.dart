import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:gas_flutter/core/app_template/model/tab_bar_model.dart';
import 'package:gas_flutter/feature/e_sifarish/constant/sifaris_constants.dart';

part 'sifarish_status_tabbar_state.dart';

class SifarishStatusTabbarCubit extends Cubit<TabBarModel> {
  SifarishStatusTabbarCubit()
      : super(
          SifarisConstants.statusType.first,
        );

  void reset() => emit(SifarisConstants.statusType.first);
  void updateSlug(String slug) {
    final TabBarModel tabBarModel = SifarisConstants.statusType
        .firstWhere((TabBarModel element) => element.slug == slug);
    emit(tabBarModel);
  }

  static int getIndexBySlug({required String slug}) =>
      SifarisConstants.statusType
          .indexWhere((TabBarModel element) => element.slug == slug);

  static String getSlugByIndex({required int index}) =>
      SifarisConstants.statusType[index].slug;
}

// import 'package:bloc/bloc.dart';
// import 'package:gas_flutter/feature/admin/feature/gunaso/constant/gunaso_constant.dart';
// import 'package:gas_flutter/feature/notification/constant/notification_constants.dart';
// import 'package:injectable/injectable.dart';

// @lazySingleton
// class GunasoStatusTabbarCubit extends Cubit<String> {
//   GunasoStatusTabbarCubit()
//       : super(
//           GunasoConstant.pendingSlug,
//         );

//   void reset() => emit('');
//   void updateSlug(String slug) {
//     emit(slug);
//   }
// }
