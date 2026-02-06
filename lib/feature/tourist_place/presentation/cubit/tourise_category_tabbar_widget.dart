import 'package:bloc/bloc.dart';
import 'package:gas_flutter/feature/department/constants/deparment_constants.dart';
import 'package:gas_flutter/feature/tourist_place/domain/dao/tourise_category_dao.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class TouriseCategoryTabbarCubit extends Cubit<TouriseCategoryDao?> {
  TouriseCategoryTabbarCubit()
      : super(
          null,
        );

  void reset() => emit(null);
  void updateSlug(TouriseCategoryDao? slug) {
    emit(slug);
  }
}
