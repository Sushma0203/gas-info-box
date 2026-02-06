import 'package:gas_flutter/core/app_template/model/pagination_model.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/network/base_api_request.dart';
import 'package:gas_flutter/core/type_def/app_type_def.dart';
import 'package:gas_flutter/feature/educational/data/repo/educational_repo.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/constant/enums.dart';

@LazySingleton(as: EducationalRepository)
class EducationalRepoImpl implements EducationalRepository {
  final String _educationalListUrl = '/educationalInstitution';

  @override
  FutureDynamicFailure fetchEducationalList() {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _educationalListUrl,
      apiMethods: ApiMethods.get,
      isToRefresh: true,
      // queryParams: queryParam.toJson(),
    );
  }

    @override
      FutureDynamicFailure fetchEducationalInfo({ required int eduId,}) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: '$_educationalListUrl/$eduId',
      apiMethods: ApiMethods.get,
    );
  }
  



}
