import 'package:bloc/bloc.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/feature/home/constants/home_screen_constant.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class BottomNavCubit extends Cubit<(int currentIndex, String activeSlug)> {
  BottomNavCubit()
      : super(
          (
            0,
            HomeScreenConstant.homeScreenSlug,
          ),
        );
  void reset() => emit((0, HomeScreenConstant.homeScreenSlug));
  void updateBottomNavBar({
    required int currentIndex,
    required String activeSlug,
  }) {
    emit((
      currentIndex,
      activeSlug,
    ));
  }
}
