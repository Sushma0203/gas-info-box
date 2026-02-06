import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gas_flutter/core/local_storage/shared_pref/shared_pref_func.dart';
import 'package:gas_flutter/core/local_storage/shared_pref/shared_prefs_keys.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class ThemeCubit extends Cubit<bool> {
  ThemeCubit() : super(getBool(key: SharedPrefsKeys.appThemeKey) ?? true);

  void toggleTheme() async {
    bool toggledValue = !state;
    emit(toggledValue);
    setBool(key: SharedPrefsKeys.appThemeKey, value: toggledValue);
  }
}
