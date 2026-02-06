import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:gas_flutter/core/type_def/app_type_def.dart';
import 'package:gas_flutter/feature/common/abs/abs_normal_state.dart';
import 'package:gas_flutter/feature/e_sifarish/model/land_house_info_sifarish_model.dart';
import 'package:gas_flutter/feature/e_sifarish/repo/sifarish_repo.dart';

part 'get_house_land_info_sifarish_state.dart';

class GetHouseLandInfoSifarishCubit
    extends Cubit<GetHouseLandInfoSifarishState> {
  SifarisRepoImpl _repo = SifarisRepoImpl();

  GetHouseLandInfoSifarishCubit() : super(GetHouseLandInfoSifarishInitial());

  void fetchLandInfo({required int kittaNo}) async {
    // while user selecting kitta no must clear its state
    emit(state.copyWith(houseInfoState: AbsNormalInitialState()));

    DynamicFailure resp = await _repo.fetchLandInfo(kittaNo: kittaNo);
    resp.fold(
      (l) {
        LandInfoSifarishModel model =
            LandInfoSifarishModel.fromJson(l.data['data']);
        emit(state.copyWith(
            landInfoState: state.landInfoState.copyWith(
          data: model,
          absNormalStatus: AbsNormalStatus.success,
        )));
      },
      (r) => emit(
        state.copyWith(
          landInfoState: state.landInfoState.copyWith(
            absNormalStatus: AbsNormalStatus.error,
          ),
        ),
      ),
    );
  }

  void fetchHouseInfo({required int houseNo}) async {
    DynamicFailure resp = await _repo.fetchHouseInfo(houseNo: houseNo);
    resp.fold(
      (l) {
        HouseInfoSifarishModel model =
            HouseInfoSifarishModel.fromJson(l.data['data']);
        emit(state.copyWith(
            houseInfoState: state.houseInfoState.copyWith(
          data: model,
          absNormalStatus: AbsNormalStatus.success,
        )));
      },
      (r) => emit(
        state.copyWith(
          houseInfoState: state.houseInfoState.copyWith(
            absNormalStatus: AbsNormalStatus.error,
          ),
        ),
      ),
    );
  }
}
