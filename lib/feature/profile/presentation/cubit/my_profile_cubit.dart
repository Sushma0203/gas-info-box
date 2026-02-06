import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/app_template/utils/app_toast.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/local_storage/shared_pref/shared_pref_func.dart';
import 'package:gas_flutter/core/local_storage/shared_pref/shared_prefs_keys.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/feature/auth/data/repo/auth_repo.dart';
import 'package:gas_flutter/feature/profile/domain/dao/kyc_model.dart';
import 'package:gas_flutter/feature/profile/domain/dao/my_profile_dao.dart';
import 'package:gas_flutter/feature/profile/presentation/cubit/my_profile_state.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/failure_state.dart';

@lazySingleton
class MyProfileCubit extends BaseCubit<MyProfileState> {
  MyProfileCubit() : super(MyProfileStateInitial());

  void resetState() => emit(MyProfileStateInitial());

  void fetchInfo() async {
    emit(state.copyWith(
      myProfileState: refreshState<MyProfileDao>(null),
    ));
    AbsNormalState<MyProfileDao> updatedState = await callApiForMap(
      absNormalState: state.myProfileState,
      apiCall: () => getIt<AuthRepo>().profileInfo(),
      fromJson: MyProfileDao.fromJson,
      onSuccess: (val) {
        MyProfileDao? profileData =
            val?.data != null && val?.data is Map && val?.data['data'] != null
                ? MyProfileDao.fromJson(val?.data['data'])
                : null;
        setString(
          key: SharedPrefsKeys.currentUserId,
          value: profileData?.userId?.toString() ?? '',
        );
      },
      onFailure: (FailureState r) {},
    );

    emit(state.copyWith(
      myProfileState: updatedState,
    ));
  }

  void updateProfile({
    required MyProfileDao dto,
  }) async {
    emit(state.copyWith(
      editProfileState: refreshState<MyProfileDao>(null),
    ));
    AbsNormalState<MyProfileDao> updatedState = await callApiForSuccess(
      absNormalState: state.editProfileState,
      apiCall: () => getIt<AuthRepo>().updateProfile(
        dto: dto,
      ),
      onSuccess: (val) {
        fetchInfo();
        getIt<NavigationService>().pop();
        showSuccessToast(message: 'Profile updated successfully');
      },
      onFailure: (FailureState r) {
        showErrorToast(message: 'Failed to update profile');
      },
    );

    emit(
      state.copyWith(
        editProfileState: updatedState,
      ),
    );
  }

  void submitKycProfile(KycRequest model) async {
    emit(state.copyWith(
      kycState: refreshState<KycRequest>(null),
    ));
    AbsNormalState<KycRequest> updatedState = await callApiForSuccess(
      absNormalState: state.kycState,
      apiCall: () => getIt<AuthRepo>().verifyKyc(
        model: model,
      ),
      onSuccess: (val) {
        fetchInfo();
        fetchKycProfile();

        getIt<NavigationService>().pop();
        showSuccessToast(message: 'KYC submitted successfully');
      },
      onFailure: (FailureState r) {
        showErrorToast(message: 'Failed to submit KYC');
      },
    );

    emit(
      state.copyWith(
        kycState: updatedState,
      ),
    );
  }

  void fetchKycProfile() {
    print('Fetching profile info');

    emit(state.copyWith(
      kycProfileState: refreshState<KycRequest>(null),
    ));

    callApiForMap(
      absNormalState: state.kycProfileState,
      apiCall: () => getIt<AuthRepo>().getKycProfile(),
      fromJson: KycRequest.fromJson,
      onSuccess: (val) {},
      onFailure: (FailureState r) {},
    ).then((updatedState) {
      emit(state.copyWith(
        kycProfileState: updatedState,
      ));
    });
  }
}
