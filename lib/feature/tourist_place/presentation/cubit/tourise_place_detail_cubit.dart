import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/tourist_place/data/repo/tourist_repo.dart';
import 'package:gas_flutter/feature/tourist_place/domain/dao/tourist_dao.dart';
import 'package:network_service/network/failure_state.dart';

class TourisePlaceDetailCubit extends BaseCubit<AbsNormalState<TouristDao>> {
  TourisePlaceDetailCubit() : super(initialState<TouristDao>());

  void resetState() => emit(initialState<TouristDao>());

  void fetchDetails({required String id}) async {
    emit(refreshState(null));
    AbsNormalState<TouristDao> updatedState = await callApiForMap(
      absNormalState: state,
      apiCall: () => getIt<TouristRepo>().fetchTouristPlaceDetails(
        touristId: id,
      ),
      fromJson: TouristDao.fromJson,
      onSuccess: (val) {},
      onFailure: (FailureState r) {},
    );

    emit(updatedState);
  }
}
