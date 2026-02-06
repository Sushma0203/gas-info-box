import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/tourist_place/domain/dao/tourise_category_dao.dart';
import 'package:gas_flutter/feature/tourist_place/presentation/cubit/tourise_category_tabbar_widget.dart';
import 'package:gas_flutter/feature/tourist_place/presentation/cubit/tourist_list_cubit.dart';

mixin TouristListMixin {
  // TouriseCategoryDao? get selectedCategory =>
  //     getIt<TouriseCategoryTabbarCubit>().state;
  void fetchTouristList({bool isRefresh = false, required int placeId}) {
    getIt<TouristListCubit>().fetchTouristList(
      categoryId: placeId,
      isToRefresh: isRefresh,
    );
  }
}
