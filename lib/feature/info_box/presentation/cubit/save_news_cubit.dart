import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/app_template/utils/app_toast.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/feature/info_box/data/repo/info_box_repo.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/employee_dao.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/save_news_dao.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/failure_state.dart';

@lazySingleton
class SaveNewsCubit extends BaseCubit<AbsNormalState> {
  SaveNewsCubit() : super(initialState());

  void resetState() => emit(initialState());

  void saveNews({required SaveNewsDao dto}) async {
    emit(refreshState(null));
    AbsNormalState updatedState = await callApiForSuccess(
      absNormalState: state,
      apiCall: () => getIt<InfoBoxRepo>().saveNews(dto: dto),
      onSuccess: (val) {
        showSuccessToast(message: 'सफलतापूर्वक समाचार पोस्ट गरियो।');
        getIt<NavigationService>().pop();
      },
      onFailure: (FailureState r) {
        showErrorToast(message: r.message ?? 'Failed to save news');
      },
    );

    emit(updatedState);
  }
}
