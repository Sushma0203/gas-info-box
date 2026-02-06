import 'package:gas_flutter/core/config/abs_app_config.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/utils/service_locator.dart';

class DependencyConfigurator implements AbsAppConfigurator {
  @override
  Future<void> configure() async {
    configureDependencies();
    await serviceLocator();
  }
}
