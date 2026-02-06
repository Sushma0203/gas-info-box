import 'package:equatable/equatable.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/feature/profile/domain/dao/kyc_model.dart';
import 'package:gas_flutter/feature/profile/domain/dao/my_profile_dao.dart';

sealed class MyProfileState extends Equatable {
  final AbsNormalState<MyProfileDao> myProfileState;
  final AbsNormalState<MyProfileDao> editProfileState;
  final AbsNormalState<KycRequest> kycState;
  final AbsNormalState<KycRequest> kycProfileState;

  const MyProfileState({
    required this.myProfileState,
    required this.editProfileState,
    required this.kycState,
    required this.kycProfileState,
  });

  @override
  List<Object> get props => [
        myProfileState,
        editProfileState,
        kycState,
        kycProfileState,
      ];

  MyProfileState copyWith({
    AbsNormalState<MyProfileDao>? myProfileState,
    AbsNormalState<MyProfileDao>? editProfileState,
    AbsNormalState<KycRequest>? kycState,
    AbsNormalState<KycRequest>? kycProfileState,
  });
}

final class MyProfileStateImpl extends MyProfileState {
  const MyProfileStateImpl({
    required super.myProfileState,
    required super.editProfileState,
    required super.kycState,
    required super.kycProfileState,
  });

  @override
  MyProfileStateImpl copyWith({
    AbsNormalState<MyProfileDao>? myProfileState,
    AbsNormalState<MyProfileDao>? editProfileState,
    AbsNormalState<KycRequest>? kycState,
    AbsNormalState<KycRequest>? kycProfileState,
  }) {
    return MyProfileStateImpl(
      myProfileState: myProfileState ?? this.myProfileState,
      editProfileState: editProfileState ?? this.editProfileState,
      kycState: kycState ?? this.kycState,
      kycProfileState: kycProfileState ?? this.kycProfileState,
    );
  }
}

final class MyProfileStateInitial extends MyProfileStateImpl {
  MyProfileStateInitial()
      : super(
          myProfileState: initialState<MyProfileDao>(),
          editProfileState: initialState<MyProfileDao>(),
          kycState: initialState<KycRequest>(),
          kycProfileState: initialState<KycRequest>(),
        );
}
