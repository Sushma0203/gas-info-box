import 'package:gas_flutter/core/config/abs_app_config.dart';
import 'package:gas_flutter/core/network/api_request.dart';

class NetworkConfigurator implements AbsAppConfigurator {
  @override
  Future<void> configure() async {
    initializeNetworkService();
    print('Network initialized');
  }
}
