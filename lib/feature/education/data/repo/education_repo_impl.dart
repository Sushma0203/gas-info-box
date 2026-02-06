import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/network/base_api_request.dart';
import 'package:gas_flutter/core/type_def/app_type_def.dart';
import 'package:gas_flutter/feature/education/data/repo/education_repo.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/constant/enums.dart';

@LazySingleton(as: EducationRepo)
class EducationRepoImpl implements EducationRepo {
  final String _educationListUrl = '/education-list';
  @override
  FutureDynamicFailure fetchEducationList() {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _educationListUrl,
      apiMethods: ApiMethods.get,
    );
  }
}
