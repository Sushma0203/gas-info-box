import 'package:gas_flutter/core/config/abs_app_config.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/core/global_data/global_var_data.dart';

class SharedPreferenceConfig implements AbsAppConfigurator {
  @override
  Future<void> configure() async {
    AppGlobalVarData.updateCurrentSociairEnvEnum(EnvEnum.prod);
  }
}
