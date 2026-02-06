import 'package:gas_flutter/core/app_template/model/pagination_model.dart';
import 'package:gas_flutter/core/type_def/app_type_def.dart';
import 'package:gas_flutter/feature/department/presentation/screen/department_services_screen.dart';

abstract class DepartmentRepo {
  FutureDynamicFailure fetchAllDepartments({
    bool isFromWadaPatra = false,
    bool isToLoadall = false,
    required PaginationFilterParamModel queryParam,
  });

  FutureDynamicFailure fetchDeparmentServices({
    required DepartmentServicesScreenArg dto,
    required PaginationFilterParamModel queryParam,
  });
}
