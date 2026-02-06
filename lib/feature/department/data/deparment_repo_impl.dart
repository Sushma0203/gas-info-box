import 'package:gas_flutter/core/app_template/model/pagination_model.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/network/base_api_request.dart';
import 'package:gas_flutter/core/type_def/app_type_def.dart';
import 'package:gas_flutter/feature/department/data/department_repo.dart';
import 'package:gas_flutter/feature/department/presentation/screen/department_services_screen.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/constant/enums.dart';

@LazySingleton(as: DepartmentRepo)
class DeparmentRepoImpl implements DepartmentRepo {
  final String _deparmentUrl = '/departmentlist';
  final String _deparmentServiceListUrl = '/serviceList';

  @override
  FutureDynamicFailure fetchAllDepartments({
    bool isFromWadaPatra = false,
    required PaginationFilterParamModel queryParam,
    bool isToLoadall = false,
    int? id,
  }) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _deparmentUrl,
      apiMethods: ApiMethods.get,
      // isToCache: true,
      isToRefresh: true,
      queryParams: queryParam.toJson(),
    );
  }

  @override
  FutureDynamicFailure fetchDeparmentServices({
    required DepartmentServicesScreenArg dto,
    required PaginationFilterParamModel queryParam,
  }) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: dto.isForWadaPatra
          ? '/serviceType/${dto.id}'
          : _deparmentServiceListUrl,
      apiMethods: ApiMethods.get,
      // isToCache: true,
      queryParams: !dto.isForWadaPatra
          ? (dto.toJson()
            ..addAll({
              ...queryParam.toJson(),
            }))
          : {},
      isToRefresh: true,
    );
  }
}
