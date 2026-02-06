import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gas_flutter/core/local_storage/shared_pref/shared_pref_func.dart';
import 'package:gas_flutter/core/local_storage/shared_pref/shared_prefs_keys.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class LanguageCubit extends Cubit<bool> {
  LanguageCubit()
      : super(getBool(key: SharedPrefsKeys.localizationKey) ?? false);

  void toggleLanguage({bool isEnglish = false}) async {
    if (isEnglish) {
      emit(true);
      setBool(key: SharedPrefsKeys.localizationKey, value: true);
    } else {
      emit(false);
      setBool(key: SharedPrefsKeys.localizationKey, value: false);
    }
  }
}


// @lazySingleton
// class LanguageCubit extends Cubit<bool> {
//   // false = Nepali, true = English
//   LanguageCubit()
//       : super(getBool(key: SharedPrefsKeys.localizationKey) ?? true);

//   void setEnglish() {
//     emit(true);
//     setBool(key: SharedPrefsKeys.localizationKey, value: true);
//   }

//   void setNepali() {
//     emit(false);
//     setBool(key: SharedPrefsKeys.localizationKey, value: false);
//   }
// }

