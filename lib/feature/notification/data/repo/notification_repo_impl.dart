import 'package:gas_flutter/core/app_template/model/pagination_model.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/network/base_api_request.dart';
import 'package:gas_flutter/core/type_def/app_type_def.dart';
import 'package:gas_flutter/feature/notification/data/repo/notification_repo.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/constant/enums.dart';

@LazySingleton(as: NotificationRepo)
class NotificationRepoImpl implements NotificationRepo {
  static final String _notificationList = '/notificationList';
  static final String _notificationSetSeen = '/setSeen';
  @override
  FutureDynamicFailure fetchNotificationList({
    bool isToRefresh = false,
    PaginationFilterParamModel? queryFilter,
    required String type,
  }) {
    return getIt<BaseApiRequest>().getResponse(
        endPoint: _notificationList,
        apiMethods: ApiMethods.get,
        queryParams: {
          'type': type.toLowerCase() == 'all'
              ? type.toLowerCase()
              : type.toUpperCase(),
          ...queryFilter?.toJson() ?? {}
        });
  }

  @override
  FutureDynamicFailure setSeenNotification({required int notificationId}) {
    return getIt<BaseApiRequest>().getResponse(
        endPoint: _notificationSetSeen,
        apiMethods: ApiMethods.post,
        body: {
          'notification_id': notificationId,
        });
  }
}
