import 'package:gas_flutter/core/app_template/model/pagination_model.dart';
import 'package:gas_flutter/core/type_def/app_type_def.dart';
import 'package:gas_flutter/feature/gunaso/domain/dto/gunaso_forward_submission_dto.dart';
import 'package:gas_flutter/feature/gunaso/domain/dto/gunaso_request_dto.dart';

abstract class GunasoRepo {
  FutureDynamicFailure gunasoRequest({
    required GunasoRequestDto dto,
  });
  FutureDynamicFailure fetchGunasoList({
    required PaginationFilterParamModel queryParam,
    String? status,
  });
  FutureDynamicFailure fetchGunasoDetails({
    required String id,
  });

  FutureDynamicFailure cancelGunaso({
    required String id,
  });

  // admin gunaso

  FutureDynamicFailure forwardMemberList();
  FutureDynamicFailure submitForwardGunaso({
    required GunasoForwardSubmissionDto dto,
  });

  FutureDynamicFailure gunasoTypeList();
  FutureDynamicFailure gunasoUserList({
    required PaginationFilterParamModel queryParam,
  });
}
