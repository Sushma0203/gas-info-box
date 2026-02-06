import 'package:bloc/bloc.dart';
import 'package:gas_flutter/feature/municipality_service/constants/municipality_service_constants.dart';
import 'package:gas_flutter/feature/notification/constant/notification_constants.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class NotificationTabCubit extends Cubit<String> {
  NotificationTabCubit()
      : super(
          NotificationConstants.all,
        );

  void reset() => emit('');
  void updateSlug(String slug) {
    emit(slug);
  }
}
