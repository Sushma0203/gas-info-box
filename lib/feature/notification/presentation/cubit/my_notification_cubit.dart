import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/app_template/model/pagination_model.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/notification/constant/notification_constants.dart';
import 'package:gas_flutter/feature/notification/data/repo/notification_repo.dart';
import 'package:gas_flutter/feature/notification/domain/notification_model.dart';
import 'package:gas_flutter/feature/notification/presentation/cubit/notification_tab_cubit.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/failure_state.dart';

@lazySingleton
class MyNotificationCubit extends BaseCubit<
    AbsPaginationState<Map<String, List<NotificationModel>>>> {
  MyNotificationCubit() : super(initialPaginationState());

  Future<void> fetchNotificationList({
    bool isToRefresh = false,
    String type = NotificationConstants.all,
  }) async {
    if (isToRefresh) {
      emit(
        refreshPaginationState(null),
      );
    }
    AbsPaginationState<List<NotificationModel>> apiData =
        await callApiForPagination(
      absPaginationState: AbsPaginationState(
          absNormalStatus: state.absNormalStatus,
          currentPage: state.currentPage,
          lastPage: state.lastPage,
          totalRecord: state.totalRecord,
          failure: state.failure,
          data: [
            ...?state.data?[NotificationConstants.seen],
            ...?state.data?[NotificationConstants.unseen]
          ]),
      apiCall: () => getIt<NotificationRepo>().fetchNotificationList(
          type: type,
          queryFilter: PaginationFilterParamModel().copyWith(
            currentPage: state.currentPage,
          )),
      fromJson: NotificationModel.fromJson,
      onSuccess: (val) {},
      onFailure: (FailureState r) {},
      isToRefresh: isToRefresh,
    );

    List<NotificationModel> seen = [];
    List<NotificationModel> unseen = [];
    for (NotificationModel ele in (apiData.data ?? [])) {
      if (!(ele.isSeen ?? false)) {
        unseen.add(ele);
      } else {
        seen.add(ele);
      }
    }
    Map<String, List<NotificationModel>> data = {
      NotificationConstants.seen: seen,
      NotificationConstants.unseen: unseen
    };
    AbsPaginationState<Map<String, List<NotificationModel>>> updatedState =
        AbsPaginationState(
      absNormalStatus: apiData.absNormalStatus,
      currentPage: apiData.currentPage,
      failure: apiData.failure,
      lastPage: apiData.lastPage,
      totalRecord: apiData.totalRecord,
      data: data,
    );

    emit(updatedState);
  }

  Future<void> setNotificationSeen({required int notificationId}) async {
    var apiData = await callApiForSuccess(
        absNormalState: AbsNormalState(),
        apiCall: () => getIt<NotificationRepo>()
            .setSeenNotification(notificationId: notificationId),
        onFailure: (r) {},
        onSuccess: (l) {
          fetchNotificationList(
            isToRefresh: true,
            type: getIt<NotificationTabCubit>().state,
          );
        });

    List<NotificationModel> seen = [
      ...?state.data?[NotificationConstants.seen]
    ];
    List<NotificationModel> unseen = [
      ...?state.data?[NotificationConstants.unseen]
    ];

    int seenIndex = unseen.indexWhere((ele) => ele.id == notificationId);
    if (seenIndex > -1) {
      NotificationModel seenData = unseen[seenIndex];
      unseen.removeAt(seenIndex);
      seen.add(seenData.copyWith(isUnread: false, isSeen: true));
    }

    Map<String, List<NotificationModel>> data = {
      NotificationConstants.seen: seen,
      NotificationConstants.unseen: unseen
    };
    emit(
      state.copyWith(data: data),
    );
  }
}
