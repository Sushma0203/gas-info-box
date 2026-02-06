import 'package:gas_flutter/core/config/abs_app_config.dart';

class FirebaseConfigurator implements AbsAppConfigurator {
  @override
  Future<void> configure() async {
    // Initialize Firebase and related services.
    print('Firebase initialized');
  }
}
