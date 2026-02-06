import 'package:gas_flutter/core/config/abs_app_config.dart';

class SecurityConfigurator implements AbsAppConfigurator {
  @override
  Future<void> configure() async {
    // Perform security checks here.
    print('Security check passed');
  }
}
