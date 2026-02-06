import 'package:gas_flutter/core/app_template/model/pagination_model.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/network/base_api_request.dart';
import 'package:gas_flutter/core/type_def/app_type_def.dart';
import 'package:gas_flutter/feature/health/data/repo/health_repo.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/constant/enums.dart';

@LazySingleton(as: HealthRepo)
class HealthRepoImpl implements HealthRepo {
  final String _healthCareUrl = '/healthcareList';
  final String _healthServicesUrl = '/healthServices';

  @override
  FutureDynamicFailure fetchHealthCareList({
    required PaginationFilterParamModel queryParam,
  }) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _healthCareUrl,
      apiMethods: ApiMethods.get,
      isToRefresh: true,
      queryParams: queryParam.toJson(),
    );
  }

  @override
  FutureDynamicFailure fetchHealthServices({
    required String healthCareId,
  }) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: '$_healthServicesUrl/$healthCareId',
      apiMethods: ApiMethods.get,
      queryParams: {
        "type": "service",
      },
      isToRefresh: true,
    );
  }

  @override
  FutureDynamicFailure fetchHealthEmployee({required String healthCareId}) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: '$_healthServicesUrl/$healthCareId',
      apiMethods: ApiMethods.get,
      isToRefresh: true,
      queryParams: {
        "type": "employee",
        ...PaginationFilterParamModel()
            .copyWith(
              rowsPerPage: 1000,
            )
            .toJson()
      },
    );
  }
}
