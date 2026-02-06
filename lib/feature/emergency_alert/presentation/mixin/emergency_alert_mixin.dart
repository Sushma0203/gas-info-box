import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/emergency_alert/presentation/cubit/emergency_alerts_list_cubit.dart';

mixin EmergencyAlertMixin {
  void fetchEmergencyAlertApi({
    bool isRefresh = false,
  }) {
    getIt<EmergencyAlertListCubit>().fetchEmergencyAlertList(
      isToRefresh: isRefresh,
    );
  }
}
