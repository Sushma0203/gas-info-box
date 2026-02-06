import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/local_storage/shared_pref/shared_pref_func.dart';
import 'package:gas_flutter/core/pusher_service/pusher_service.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/emergency_alert/presentation/cubit/my_emergency_list_cubit.dart';

class AppClearService {
  Future<void> clearAppData() async {
    // final String fcmToken =
    //     getString(key: SharedPrefsKeys.firebaseKeys.fcmTokenKey) ?? '';

    // await PusherService().disconnect();

    clearSharedPrefsData();
    // setString(
    //   key: SharedPrefsKeys.firebaseKeys.fcmTokenKey,
    //   value: fcmToken,
    // );

    getIt<MyEmergencyListCubit>().resetState();
    getIt<NavigationService>()
        .pushNamedAndRemoveUntil(RouteName.gasLandingRoute, true);
  }
}
