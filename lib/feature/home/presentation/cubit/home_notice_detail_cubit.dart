import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/home/data/home_repo.dart';
import 'package:gas_flutter/feature/home/domain/model/notice_dao.dart';
import 'package:network_service/network/failure_state.dart';

class HomeNoticeDetailCubit extends BaseCubit<AbsNormalState<NoticeDao>> {
  HomeNoticeDetailCubit() : super(initialState<NoticeDao>());

  void resetState() => emit(initialState<NoticeDao>());

  void fetchNotice({required String id}) async {
    emit(refreshState(null));
    AbsNormalState<NoticeDao> updatedState = await callApiForMap(
      absNormalState: state,
      apiCall: () => getIt<HomeRepo>().getNoticeDetail(id: id),
      fromJson: NoticeDao.fromJson,
      onSuccess: (val) {},
      onFailure: (FailureState r) {},
    );

    emit(updatedState);
  }
}
