import 'package:gas_flutter/core/app_template/model/pagination_model.dart';
import 'package:gas_flutter/core/type_def/app_type_def.dart';

abstract class ScanRepo {
  FutureDynamicFailure fetchScanList(
  //   {
  //   required PaginationFilterParamModel queryParam,
  //   String? status,
  // }
  );

  FutureDynamicFailure fetchScanDetails({
    required String id,
  });
}
