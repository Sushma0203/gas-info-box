import 'package:dio/dio.dart';
import 'package:gas_flutter/core/app_template/model/pagination_model.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/network/base_api_request.dart';
import 'package:gas_flutter/core/type_def/app_type_def.dart';
import 'package:gas_flutter/feature/gunaso/data/repo/gunaso_repo.dart';
import 'package:gas_flutter/feature/gunaso/domain/dto/gunaso_forward_submission_dto.dart';
import 'package:gas_flutter/feature/gunaso/domain/dto/gunaso_request_dto.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/constant/enums.dart';

@LazySingleton(as: GunasoRepo)
class GunasoRepoImpl implements GunasoRepo {
  static const String _requestGunasoUrl = '/requestComplaint';
  static const String _gunasoList = '/complaints';
  static const String _gunasoTypeList = '/complaintTypeList';

  @override
  FutureDynamicFailure gunasoRequest({required GunasoRequestDto dto}) {
    return dto.image == null && dto.isForUpdate
        ? getIt<BaseApiRequest>().getResponse(
            endPoint: '$_gunasoList/${dto.id}/update',
            unAuthorizedCallBack: () {},
            apiMethods: ApiMethods.put,
            body: dto.toJson(),
          )
        : dto.image != null
            ? getIt<BaseApiRequest>().uploadAnySingleFile(
                endPoint: _requestGunasoUrl,
                file: dto.image!,
                formData: FormData.fromMap(
                  dto.toJson(),
                ),
                key: 'file_name',
                uploadType: UploadType.png,
                unAuthorizedCallBack: () {},
                loadingIndicatorCallBack: () {},
              )
            : getIt<BaseApiRequest>().getResponse(
                endPoint: _requestGunasoUrl,
                unAuthorizedCallBack: () {},
                apiMethods: ApiMethods.post,
                body: dto.toJson(),
              );
  }

  @override
  FutureDynamicFailure fetchGunasoList({
    required PaginationFilterParamModel queryParam,
    String? status,
  }) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _gunasoList,
      apiMethods: ApiMethods.get,
      queryParams: queryParam.toJson()
        ..addAll({
          if (status != null) 'status': status,
        }),
      isToCache: true,
      isToRefresh: true,
    );
  }

  @override
  FutureDynamicFailure fetchGunasoDetails({required String id}) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: '$_gunasoList/$id',
      apiMethods: ApiMethods.get,
    );
  }

  @override
  FutureDynamicFailure cancelGunaso({required String id}) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: '$_gunasoList/$id/delete',
      apiMethods: ApiMethods.delete,
    );
  }

// admin gunaso apis

  @override
  FutureDynamicFailure forwardMemberList() {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: '/forwardMemberList',
      apiMethods: ApiMethods.get,
    );
  }

  @override
  FutureDynamicFailure gunasoTypeList() {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _gunasoTypeList,
      apiMethods: ApiMethods.get,
    );
  }

  @override
  FutureDynamicFailure submitForwardGunaso({
    required GunasoForwardSubmissionDto dto,
  }) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: '/complaints/${dto.gunasoId}/handover',
      apiMethods: ApiMethods.post,
      body: dto.toJson(),
    );
  }

  @override
  FutureDynamicFailure gunasoUserList({
    required PaginationFilterParamModel queryParam,
  }) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: '/gunasopratinidhiList',
      apiMethods: ApiMethods.get,
    );
  }
}
