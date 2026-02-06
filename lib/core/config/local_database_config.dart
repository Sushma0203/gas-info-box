import 'package:gas_flutter/core/config/abs_app_config.dart';

class LocalDatabaseConfigurator implements AbsAppConfigurator {
  @override
  Future<void> configure() async {
    // Initialize local database connections.
    print('Local databases initialized');
  }
}
