import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/feature/municipality_service/constants/municipality_service_constants.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class TabbarCubit extends Cubit<String> {
  TabbarCubit()
      : super(
          MunicipalityServiceConstants.departmentSlug,
        );

  void reset() => emit('');
  void updateSlug(String slug) {
    emit(slug);
  }
}
