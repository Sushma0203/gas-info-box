import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:gas_flutter/core/config/abs_app_config.dart';
import 'package:gas_flutter/core/env/app_environment.dart';

class EnvironmentConfigurator implements AbsAppConfigurator {
  @override
  Future<void> configure() async {
    await dotenv.load(
      fileName:
          // sociairEnvEnum == EnvEnum.dev
          // ?
          // AppDevEnvironment().envFileName
          // :
          AppProdEnvironment().envFileName,
    );
  }
}
