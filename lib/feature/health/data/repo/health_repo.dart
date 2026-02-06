import 'package:gas_flutter/core/app_template/model/pagination_model.dart';
import 'package:gas_flutter/core/type_def/app_type_def.dart';

abstract class HealthRepo {
  FutureDynamicFailure fetchHealthCareList({
    required PaginationFilterParamModel queryParam,
  });
  FutureDynamicFailure fetchHealthServices({
    required String healthCareId,
  });
  FutureDynamicFailure fetchHealthEmployee({
    required String healthCareId,
  });
}
