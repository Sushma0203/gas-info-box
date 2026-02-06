import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/app_template/model/pagination_model.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/bdms/data/repo/scan_repo.dart';
import 'package:gas_flutter/feature/bdms/domain/scan_model.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/failure_state.dart';

@lazySingleton
class ScanListCubit extends BaseCubit<AbsPaginationState<List<ScanModel>>> {
  ScanListCubit() : super(initialPaginationState());

  Future<void> fetchScanList({
    bool isToRefresh = false,
    PaginationFilterParamModel? param,
    String? status,
  }) async {
    if (isToRefresh) {
      emit(
        refreshPaginationState(null),
      );
    }
    AbsPaginationState<List<ScanModel>> updatedState =
        await callApiForPagination(
      absPaginationState: state,
      apiCall: () => getIt<ScanRepo>().fetchScanList(
        // status: status,
        // queryParam: PaginationFilterParamModel().copyWith(
        //   currentPage: state.currentPage,
        //   filters: param?.filters,
        // ),
      ),
      fromJson: ScanModel.fromJson,
      onSuccess: (val) {},
      onFailure: (FailureState r) {},
      isToRefresh: isToRefresh,
    );

    emit(updatedState);
  }
}
