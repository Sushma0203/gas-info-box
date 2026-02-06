import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/core/env/app_environment.dart';
import 'package:gas_flutter/core/global_data/global_var_data.dart';
import 'package:gas_flutter/core/network/base_api_request.dart';
import 'package:network_service/network/interface/api_request.dart';
import 'package:network_service/network/newtork_service.dart';

ApiRequest get apiRequest => getIt<BaseApiRequest>();

void initializeNetworkService() {
  NetworkService.configureNetworkService(
    baseURL: AppGlobalVarData.currentSociairEnvEnum == EnvEnum.dev
        ? AppDevEnvironment().baseUrl
        : AppProdEnvironment().baseUrl,
  );
}
