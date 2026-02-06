import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';

abstract class AbsSociairEnvironment {
  final String appName;
  final EnvEnum envEnum;
  final String envFileName;

  AbsSociairEnvironment({
    required this.appName,
    required this.envEnum,
    required this.envFileName,
  });
}

interface class IGetAppEnvData {
  String get baseUrl => dotenv.get('BASE_URL');
}

class AppProdEnvironment extends IGetAppEnvData
    implements AbsSociairEnvironment {
  @override
  String get appName => 'Gokarneshwor App';

  @override
  String get envFileName => '.env';

  @override
  EnvEnum get envEnum => EnvEnum.prod;
}

class AppDevEnvironment extends IGetAppEnvData
    implements AbsSociairEnvironment {
  @override
  String get appName => 'Dev Gokarneshwor App';

  @override
  String get envFileName => '.env.dev';

  @override
  EnvEnum get envEnum => EnvEnum.dev;
}
