import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/department/presentation/widget/department_detail_tabview_widget.dart';
import 'package:gas_flutter/feature/home/data/home_repo.dart';
import 'package:gas_flutter/feature/home/domain/model/notice_dao.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/failure_state.dart';

@lazySingleton
class HomeNoticeListCubit
    extends BaseCubit<AbsPaginationState<List<NoticeDao>>> {
  HomeNoticeListCubit() : super(initialPaginationState<List<NoticeDao>>());

  void resetState() => emit(initialPaginationState<List<NoticeDao>>());

  void fetchNotice({
    bool isToRefresh = false,
    DeparmentWardWiseNews? departmentArg,
  }) async {
    if (isToRefresh) {
      emit(refreshPaginationState(null));
    }
    AbsPaginationState<List<NoticeDao>> updatedState =
        await callApiForPagination(
      absPaginationState: state,
      apiCall: () => getIt<HomeRepo>().getNoticeList(
        isToRefresh: isToRefresh,
        deparmentWiseNews: departmentArg,
      ),
      fromJson: NoticeDao.fromJson,
      onSuccess: (val) {},
      onFailure: (FailureState r) {},
      isToRefresh: isToRefresh,
    );

    emit(updatedState);
  }
}
