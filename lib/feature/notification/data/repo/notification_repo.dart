import 'package:gas_flutter/core/app_template/model/pagination_model.dart';
import 'package:gas_flutter/core/type_def/app_type_def.dart';

abstract class NotificationRepo {
  FutureDynamicFailure fetchNotificationList({
    bool isToRefresh = false,
    required String type,
    PaginationFilterParamModel? queryFilter,
  });
  FutureDynamicFailure setSeenNotification({required int notificationId});
}
