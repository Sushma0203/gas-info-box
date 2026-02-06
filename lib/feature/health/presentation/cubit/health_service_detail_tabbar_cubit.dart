import 'package:bloc/bloc.dart';
import 'package:gas_flutter/feature/department/constants/deparment_constants.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class HealthServiceDetailTabbarCubit extends Cubit<String> {
  HealthServiceDetailTabbarCubit()
      : super(
          DepartmentConstants.serviceslug,
        );

  void reset() => emit(DepartmentConstants.service);
  void updateSlug(String slug) {
    emit(slug);
  }
}
