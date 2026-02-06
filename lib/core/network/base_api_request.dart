import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gas_flutter/core/constants/app_constants.dart';
import 'package:gas_flutter/core/local_storage/shared_pref/shared_pref_func.dart';
import 'package:gas_flutter/core/local_storage/shared_pref/shared_prefs_keys.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/api_request_impl.dart';
import 'package:network_service/network/constant/enums.dart';
import 'package:network_service/network/failure_state.dart';

@lazySingleton
class BaseApiRequest extends ApiRequestImpl {
  @override
  Future<Either<Response<dynamic>, FailureState>> getResponse({
    required String endPoint,
    required ApiMethods apiMethods,
    void Function()? unAuthorizedCallBack,
    void Function()? loadingIndicatorCallBack,
    Map<String, dynamic>? queryParams,
    dynamic body,
    Options? options,
    bool isToCache = false,
    bool isToRefresh = false,
    Duration cacheDuration = const Duration(days: 3),
    bool isToRetryOnError = false,
    int retryTimes = 3,
    bool isToLoadDataFromCache = false,
  }) {
    queryParams ??= <String, dynamic>{};

    body ??= <String, dynamic>{};

    String? accessToken = getString(key: SharedPrefsKeys.accessToken);

    String? fingerPrint = getString(
      key: SharedPrefsKeys.firebaseKeys.fingerPrint,
    );
    Options updatedOptions = options ?? Options();
    Map<String, dynamic> headers =
        updatedOptions.headers ?? <String, dynamic>{};
    headers.putIfAbsent('content-type', () => 'application/json');
    headers.putIfAbsent('Accept', () => 'application/json');
    if (accessToken != null) {
      headers.putIfAbsent('Authorization', () => 'Bearer $accessToken');
    }

    if (fingerPrint != null) {
      headers.putIfAbsent(
        SharedPrefsKeys.firebaseKeys.fingerPrint,
        () => fingerPrint,
      );
    }

    updatedOptions.headers = headers;

    return super.getResponse(
      apiMethods: apiMethods,
      unAuthorizedCallBack: () {
        log('::: unauthorized was triggered :::');
        // clearAllStateData(additionalCallback: () {
        //   getIt<NavigationService>()
        //       .pushNamedAndRemoveUntil(RouteName.loginScreenRoute, true);
        // });
        // if (unAuthorizedCallBack != null) {
        //   unAuthorizedCallBack();
        // }
      },
      queryParams: queryParams,
      body: body,
      options: updatedOptions,
      isToCache: isToCache,
      isToRefresh: isToRefresh,
      cacheDuration: cacheDuration,
      isToRetryOnError: isToRetryOnError,
      retryTimes: retryTimes,
      endPoint: endPoint,
      loadingIndicatorCallBack: loadingIndicatorCallBack ?? () {},
      isToLoadDataFromCache: isToLoadDataFromCache,
    );
  }
}
