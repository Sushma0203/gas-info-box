part of 'get_house_land_info_sifarish_cubit.dart';

sealed class GetHouseLandInfoSifarishState extends Equatable {
  final AbsNormalStateImpl<LandInfoSifarishModel> landInfoState;
  final AbsNormalStateImpl<HouseInfoSifarishModel> houseInfoState;

  const GetHouseLandInfoSifarishState({
    required this.landInfoState,
    required this.houseInfoState,
  });

  @override
  List<Object> get props => [
        landInfoState,
        houseInfoState,
      ];

  GetHouseLandInfoSifarishState copyWith({
    AbsNormalStateImpl<LandInfoSifarishModel>? landInfoState,
    AbsNormalStateImpl<HouseInfoSifarishModel>? houseInfoState,
  });
}

final class GetHouseLandInfoSifarishImpl extends GetHouseLandInfoSifarishState {
  GetHouseLandInfoSifarishImpl(
      {required super.landInfoState, required super.houseInfoState});

  GetHouseLandInfoSifarishImpl copyWith({
    AbsNormalStateImpl<LandInfoSifarishModel>? landInfoState,
    AbsNormalStateImpl<HouseInfoSifarishModel>? houseInfoState,
  }) {
    return GetHouseLandInfoSifarishImpl(
      houseInfoState: houseInfoState ?? this.houseInfoState,
      landInfoState: landInfoState ?? this.landInfoState,
    );
  }
}

final class GetHouseLandInfoSifarishInitial
    extends GetHouseLandInfoSifarishImpl {
  GetHouseLandInfoSifarishInitial()
      : super(
          houseInfoState: AbsNormalInitialState(),
          landInfoState: AbsNormalInitialState(),
        );
}
