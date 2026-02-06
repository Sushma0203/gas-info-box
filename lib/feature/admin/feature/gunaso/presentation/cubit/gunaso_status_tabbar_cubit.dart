import 'package:bloc/bloc.dart';
import 'package:gas_flutter/feature/admin/feature/gunaso/constant/gunaso_constant.dart';
import 'package:gas_flutter/feature/notification/constant/notification_constants.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GunasoStatusTabbarCubit extends Cubit<String> {
  GunasoStatusTabbarCubit()
      : super(
          GunasoConstant.pendingSlug,
        );

  void reset() => emit('');
  void updateSlug(String slug) {
    emit(slug);
  }
}
