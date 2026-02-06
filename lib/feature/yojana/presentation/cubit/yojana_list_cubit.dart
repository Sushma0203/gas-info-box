import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/app_template/model/pagination_model.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/bdms/data/repo/scan_repo.dart';
import 'package:gas_flutter/feature/bdms/domain/scan_model.dart';
import 'package:gas_flutter/feature/yojana/data/repo/yojana_repo.dart';
import 'package:gas_flutter/feature/yojana/domain/yojana_model.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/failure_state.dart';

@lazySingleton
class YojanaListCubit extends BaseCubit<AbsPaginationState<List<YojanaModel>>> {
  YojanaListCubit() : super(initialPaginationState());

  Future<void> fetchYojanaList({
    bool isToRefresh = false,
    PaginationFilterParamModel? param,
    String? status,
  }) async {
    if (isToRefresh) {
      emit(
        refreshPaginationState(null),
      );
    }
    AbsPaginationState<List<YojanaModel>> updatedState =
        await callApiForPagination(
      absPaginationState: state,
      apiCall: () => getIt<YojanaRepo>().fetchYojanaList(
        // status: status,
        // queryParam: PaginationFilterParamModel().copyWith(
        //   currentPage: state.currentPage,
        //   filters: param?.filters,
        // ),
      ),
      fromJson: YojanaModel.fromJson,
      onSuccess: (val) {},
      onFailure: (FailureState r) {},
      isToRefresh: isToRefresh,
    );

    emit(updatedState);
  }
}
