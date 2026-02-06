import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/core/local_storage/shared_pref/shared_pref_func.dart';
import 'package:gas_flutter/core/local_storage/shared_pref/shared_prefs_keys.dart';
import 'package:gas_flutter/feature/auth/constant/auth_constant.dart';
import 'package:gas_flutter/feature/auth/domain/model/user_model.dart';
import 'package:gas_flutter/feature/profile/domain/dao/my_profile_dao.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppGlobalVarData {
  // Private constructor
  AppGlobalVarData._privateConstructor();

  // Singleton instance
  static final AppGlobalVarData _instance =
      AppGlobalVarData._privateConstructor();

  // Getter for instance
  static AppGlobalVarData get instance => _instance;

  static EnvEnum _currentSociairEnvEnum = EnvEnum.prod;

  static EnvEnum get currentSociairEnvEnum => _currentSociairEnvEnum;

  static late SharedPreferences _sharedPreferences;

  static SharedPreferences get sharedPreferences => _sharedPreferences;

  static String? accessToken = getString(key: SharedPrefsKeys.accessToken);

  static String? tenantId = getString(key: SharedPrefsKeys.tenantId);

  static bool get isAuthenticated =>
      (getString(key: SharedPrefsKeys.accessToken) ?? "").isNotEmpty;

  // role wise

  static bool get isAdmin =>
      getString(key: SharedPrefsKeys.gunasoAdministratorRole) ==
      AuthConstant.admin;

  // static UserModel? getCurrentUser = getModel<UserModel>(
  //   key: SharedPrefsKeys.currentUserKey,
  //   fromJson: UserModel.fromJson,
  // );

  static void updateCurrentSociairEnvEnum(EnvEnum sociairEnvEnum) async {
    _currentSociairEnvEnum = sociairEnvEnum;
    _sharedPreferences = await SharedPreferences.getInstance();
  }
}

int? get getCurrentUserId =>
    getString(key: SharedPrefsKeys.currentUserId) != null
        ? int.tryParse(getString(key: SharedPrefsKeys.currentUserId)!)
        : null;

String? get getLoggedInUserRole => getString(key: SharedPrefsKeys.userRole);

