import 'package:bloc/bloc.dart';
import 'package:gas_flutter/feature/department/constants/deparment_constants.dart';

class DepartmentDetailTabbarCubit extends Cubit<String> {
  DepartmentDetailTabbarCubit()
      : super(
          DepartmentConstants.serviceslug,
        );

  void reset() => emit(DepartmentConstants.service);
  void updateSlug(String slug) {
    emit(slug);
  }
}
