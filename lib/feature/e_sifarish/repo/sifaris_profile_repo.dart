import 'package:dartz/dartz.dart';
import 'package:gas_flutter/core/constants/app_constants.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/network/base_api_request.dart';
import 'package:gas_flutter/core/type_def/app_type_def.dart';
import 'package:gas_flutter/feature/e_sifarish/model/failure_model.dart';
import 'package:gas_flutter/feature/e_sifarish/repo/sifaris_profile_interface.dart';
import 'package:network_service/network/constant/enums.dart';
import 'package:network_service/network/failure_state.dart';

Map<String, dynamic> getCommonJsonBody() {
  Map<String, dynamic> json = {
    "client_id": '35',
    "counter_code": "centralapp",
  };
  return json;
}

class SifarisRepo extends SifarisProfileInterface {
  static const String profileInfoUrl = 'api/applicantInfo';
  static const String relativeInfoUrl = 'api/applicantrelatives';
  static const String provienceRoute = "api/v1/master/provinces";
  static const String filterDistrictRoute = "api/v1/master/districtByProvince";
  static const String districtRoute = "api/v1/master/districts";
  static const String localBodyRoute = "api/localBody";
  static const String filterLocalBodyRoute =
      "api/v1/master/localLevelByDistrict";
  static const String updateProfileInfoRoute = "api/updateApplicantInfo";
  static const String updateRelativeInfoRoute =
      "api/updateApplicantRelativesInfo";
  static const String addRelativeInfoRoute = "api/ApplicantRelativesInfo";
  static const String relationListRoute = "api/v1/master/relations";

  @override
  FutureDynamicFailure fetchProfile() async {
    Map<String, dynamic> body = getCommonJsonBody();
    return getIt<BaseApiRequest>().getResponse(
      endPoint: profileInfoUrl,
      apiMethods: ApiMethods.post,
      body: body,
    );
  }

  FutureDynamicFailure fetchProvience() {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: provienceRoute,
      apiMethods: ApiMethods.get,
    );
  }

  FutureDynamicFailure fetchDistrict() {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: districtRoute,
      apiMethods: ApiMethods.get,
    );
  }

  FutureDynamicFailure filterDistrict({required int provinceId}) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: provienceRoute,
      apiMethods: ApiMethods.get,
      queryParams: {
        "parent_id": provinceId,
      },
    );
  }

  FutureDynamicFailure filterLocalBody({required int districtId}) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: filterLocalBodyRoute,
      apiMethods: ApiMethods.get,
      queryParams: {
        "parent_id": districtId,
      },
    );
  }

  @override
  FutureDynamicFailure fetchLocalBody() {
    // TODO: implement fetchLocalBody
    throw UnimplementedError();
  }

  @override
  FutureDynamicFailure fetchRelationList() {
    // TODO: implement fetchRelationList
    throw UnimplementedError();
  }

  // FutureDynamicFailure updateProfileInfo(
  //     {required SifarishLinkPostModel profileDataModel}) {
  //   return getIt<BaseApiRequest>().getResponse(
  //     endPoint: updateProfileInfoRoute,
  //     apiMethods: ApiMethod.get,
  //     queryParams: {
  //       "parent_id": districtId,
  //     },
  //     body: profileDataModel.toJson(),
  //   );
  // }

  // FutureDynamicFailure updateRelativeInfo(
  //     {required SifarishLinkPostModel relativeInfoModel}) {
  //   return locator<ApiRequest>().getResponse(
  //     endPoint: updateRelativeInfoRoute,
  //     apiMethod: ApiMethod.post,
  //     body: relativeInfoModel.toJson(),
  //   );
  // }

  // FutureDynamicFailure addRelativeInfo(
  //     {required SifarishLinkPostModel relativeInfoModel}) {
  //   return locator<ApiRequest>().getResponse(
  //     endPoint: addRelativeInfoRoute,
  //     apiMethod: ApiMethod.post,
  //     body: relativeInfoModel.toJson(),
  //   );
  // }

  // FutureDynamicFailure fetchRelationList() async {
  //   return locator<ApiRequest>().getResponse(
  //     endPoint: relationListRoute,
  //     apiMethod: ApiMethod.get,
  //   );
  // }
}
