import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/app_template/utils/app_toast.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/feature/info_box/data/repo/info_box_repo.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/suggestion_list_dao.dart';
import 'package:network_service/network/failure_state.dart';

class SuggestionDetailCubit
    extends BaseCubit<AbsNormalState<SuggestionlistDao>> {
  SuggestionDetailCubit() : super(initialState());

  void resetState() => emit(initialState());

  void fetchDetails({
    required int id,
  }) async {
    emit(refreshState(null));
    AbsNormalState<SuggestionlistDao> updatedState = await callApiForMap(
      absNormalState: state,
      fromJson: SuggestionlistDao.fromJson,
      apiCall: () => getIt<InfoBoxRepo>().fetchSuggestionDetailById(
        id: id.toString(),
      ),
      onSuccess: (val) {},
      onFailure: (FailureState r) {
        showToast(message: r.message ?? '', type: ToastEnum.error);
      },
    );

    emit(updatedState);
  }
}
