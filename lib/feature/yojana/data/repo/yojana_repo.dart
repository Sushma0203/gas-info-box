// import 'package:gas_flutter/core/app_template/model/pagination_model.dart';
import 'package:gas_flutter/core/type_def/app_type_def.dart';

abstract class YojanaRepo {
  FutureDynamicFailure fetchYojanaList(
  //   {
  //   required PaginationFilterParamModel queryParam,
  //   String? status,
  // }
  );

  FutureDynamicFailure fetchYojanaDetails({
    required String id,
  });
}
