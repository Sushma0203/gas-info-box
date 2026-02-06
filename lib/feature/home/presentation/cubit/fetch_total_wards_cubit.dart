import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/home/data/home_repo.dart';
import 'package:gas_flutter/feature/home/domain/model/image_slider_model.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/failure_state.dart';

@lazySingleton
class ImageSliderCubit extends BaseCubit<AbsNormalState<List<SliderModel>>> {
  ImageSliderCubit() : super(initialState<List<SliderModel>>());

  void resetState() => emit(initialState<List<SliderModel>>());

  void fetchSlider({bool isToRefresh = false}) async {
    AbsNormalState<List<SliderModel>> updatedState = await callApiForList(
      absNormalState: state,
      apiCall: () =>
          getIt<HomeRepo>().fetchImageSliders(isToRefresh: isToRefresh),
      fromJson: SliderModel.fromJson,
      onSuccess: () {},
      onFailure: (FailureState r) {},
    );

    emit(updatedState);
  }
}
