import 'dart:developer';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/local_storage/shared_pref/shared_pref_func.dart';
import 'package:gas_flutter/core/local_storage/shared_pref/shared_prefs_keys.dart';
import 'package:gas_flutter/feature/notification/link_device/domain/device_info_model.dart';
import 'package:gas_flutter/feature/notification/link_device/presentation/link_device/link_device_bloc.dart';
import 'package:gas_flutter/feature/notification/link_device/presentation/setup_fcm/setup_fcm_cubit.dart';
import 'package:gas_flutter/feature/notification/link_device/service/device_info_service.dart';

class FcmGenerateService {
  static Future<void> generateFcm({
    required void Function() triggerFcmSetupSuccess,
    bool isAuthenticated = false,
  }) async {
    if (isAuthenticated) {
      try {
        String? generatedFcm = await FirebaseMessaging.instance.getToken();

        /// Firstly check if the local storage contains FCM key
        /// If the device local saved fcm is null && the generated fcm isn't null, then we need to save it locally to device and call fcm link api
        String? fcmToken =
            getString(key: SharedPrefsKeys.firebaseKeys.fcmTokenKey);
        log('::: Shared Prefrence fcm token $fcmToken :::');

        if (fcmToken == null && generatedFcm != null) {
          // call device link api below this line
          getIt<SetupFcmCubit>().setUpFcm(
            fcmId: generatedFcm,
            onSuccessCallback: () async {
              DeviceInfoModel? deviceInfoModel =
                  await DeviceInfoServices.getDeviceInfo();

              log('::: First FCM setup success $generatedFcm :::');

              setString(
                key: SharedPrefsKeys.firebaseKeys.fcmTokenKey,
                value: generatedFcm,
              );

              setString(
                key: SharedPrefsKeys.firebaseKeys.fingerPrint,
                value: deviceInfoModel.fingerPrint,
              );
              getIt<LinkDeviceBloc>().add(
                LinkDeviceLinkEvent(
                  triggerFcmSetupSuccess: triggerFcmSetupSuccess,
                  fcm: generatedFcm,
                  onSuccessCallback: () {},
                ),
              );
            },
          );
        }

        /// The next condition is checking if the generated fcm is new or same as
        /// locally saved fcm
        /// If it is different than locally saved fcm then we need to call fcm link api again
        else if (fcmToken != null &&
            generatedFcm != fcmToken &&
            generatedFcm != null) {
          setString(
            key: SharedPrefsKeys.firebaseKeys.fcmTokenKey,
            value: generatedFcm,
          );
          //call fcm linking API now

          getIt<SetupFcmCubit>().setUpFcm(
            fcmId: generatedFcm,
            onSuccessCallback: () {
              getIt<LinkDeviceBloc>().add(
                LinkDeviceLinkEvent(
                  triggerFcmSetupSuccess: triggerFcmSetupSuccess,
                  fcm: generatedFcm,
                  onSuccessCallback: () {},
                ),
              );
            },
          );
        }
      } catch (e) {
        log("::: Failed to link fcm, might be failed to initialize fcm ::");
      }
    }
  }
}
