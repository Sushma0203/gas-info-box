import 'package:dartz/dartz.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/network/base_api_request.dart';
import 'package:gas_flutter/core/type_def/app_type_def.dart';
import 'package:gas_flutter/feature/e_sifarish/model/profile_model/address_model.dart';
import 'package:gas_flutter/feature/e_sifarish/repo/sifarish_interface.dart';
import 'package:dio/dio.dart' as dio;
import 'package:network_service/network/constant/enums.dart';
import 'package:network_service/network/failure_state.dart';
import '../model/filter_sifaris_model.dart';

class SifarisRepoImpl extends SifarishRepo {
  static const String STHANIYA_ESERVICE_BASE_URL = "";

  static const String SIFARIS_TYPE =
      "$STHANIYA_ESERVICE_BASE_URL/master-sifarish-type";

  static const String applicantSifarishCount =
      "$STHANIYA_ESERVICE_BASE_URL/applicant-sifarish-count";
  static const String SIFARIS_SUBTYPE =
      "$STHANIYA_ESERVICE_BASE_URL/group-sifarish";
  static const String GET_REGISTER_VALUE =
      "$STHANIYA_ESERVICE_BASE_URL/coreServiceFields";
  static const String APPLY_SIFARISH =
      "$STHANIYA_ESERVICE_BASE_URL/applyService";
  static const String SIFARISH_LIST =
      "$STHANIYA_ESERVICE_BASE_URL/applicant-sifarish-list";
  static const String SIFARISH_DETAIL =
      "$STHANIYA_ESERVICE_BASE_URL/applicant-sifarish-info";

  static const String GET_PROVINCES =
      "$STHANIYA_ESERVICE_BASE_URL/province-list";
  // static const String GET_DISTRICT_BY_PROVINCE_ID =
  //     "$STHANIYA_ESERVICE_BASE_URL/{province_id}/districts/listAll";
  static const String GET_DISTRICT_BY_PROVINCE_ID =
      "$STHANIYA_ESERVICE_BASE_URL/district-list-by-province";

  // "$STHANIYA_ESERVICE_BASE_URL/filterDistrictByProvince";
  // static const String GET_MUNICIPALITY_BY_DISTRICT_ID =
  //     "$STHANIYA_ESERVICE_BASE_URL/{district_id}/localbody/listAll";
  static const String GET_MUNICIPALITY_BY_DISTRICT_ID =
      "$STHANIYA_ESERVICE_BASE_URL/vdcMun-list-by-district";

  static const String GET_SIFARIS_DETAIL =
      "$STHANIYA_ESERVICE_BASE_URL/v1/esifarish/applicant-sifarish-info";

  static const String GET_SIFARIS_INFO =
      "$STHANIYA_ESERVICE_BASE_URL/v1/esifarish/sifarishInfo";

  static const String GET_SIFARIS_PAYMENT_CHECK =
      "$STHANIYA_ESERVICE_BASE_URL/paymentCredentials";

  static const String GET_SIFARIS_PAYMENT_VERIFY =
      "$STHANIYA_ESERVICE_BASE_URL/paymentVerification";

  static const String _landInfo =
      "$STHANIYA_ESERVICE_BASE_URL/v1/esifarish/lkandInfo";
  static const String _houseInfo =
      "$STHANIYA_ESERVICE_BASE_URL/v1/esifarish/houseInfo";

  @override
  FutureDynamicFailure fetchSifarisList({
    String status = '',
  }) async {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: SIFARISH_LIST,
      apiMethods: ApiMethods.get,
      queryParams: {
        // "sifarish_status": status,
      },
    );
  }

  @override
  FutureDynamicFailure sifarishCount() {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: applicantSifarishCount,
      apiMethods: ApiMethods.get,
    );
  }

  @override
  FutureDynamicFailure filterSifarisList(FilterSifarisModel filterModel) async {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: APPLY_SIFARISH,
      apiMethods: ApiMethods.get,
      queryParams: {
        "service_id": filterModel.sifarisType?.id ?? '',
        "from_date": filterModel.fromDateOfRegistration?.replaceAll('-', '/'),
        "to_date": filterModel.byDateOfRegistraion?.replaceAll('-', '/'),
      },
    );
  }

  @override
  FutureDynamicFailure fetchSifarishType() {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: SIFARIS_TYPE,
      apiMethods: ApiMethods.get,
    );
  }

  @override
  FutureDynamicFailure fetchSifarishSubtypeType(String id) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: '$SIFARIS_SUBTYPE/$id',
      apiMethods: ApiMethods.get,
    );
  }

  @override
  FutureDynamicFailure fetchSifarishDynamicForm(String id) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: '$GET_REGISTER_VALUE/$id',
      apiMethods: ApiMethods.get,
    );
  }

  @override
  FutureDynamicFailure applySifaris(Map<String, dynamic> body) {
    // Map<String, String> header = getHeaders();
    // header['Content-Type'] = 'multipart/form-data';
    dio.FormData formBody = dio.FormData.fromMap(body);
    return getIt<BaseApiRequest>().getResponse(
      endPoint: APPLY_SIFARISH,
      apiMethods: ApiMethods.post,
      body: formBody,
      options: dio.Options(
        headers: {},
      ),
    );
    // decodeApiResponseUtils(
    //   _apiManager.dio!.post(
    //     APPLY_SIFARISH,
    //     data: formBody,
    //     options: dio.Options(headers: header),
    //   ),
    //   showProgressDialogue: true,
    //   showToastMsg: true,
    // );
  }

  @override
  Future<List<AddressModel>> getDistrictByProvinceId(String provinceId) async {
    Either<dynamic, FailureState> response =
        await getIt<BaseApiRequest>().getResponse(
      endPoint: '$GET_DISTRICT_BY_PROVINCE_ID/$provinceId',
      apiMethods: ApiMethods.get,
    );

    List<AddressModel> list = [];
    response.fold((l) {
      var data = (l.data as Map)['data'] is List ? (l.data as Map)['data'] : [];

      if (data != null) {
        for (var i in data) {
          list.add(AddressModel.fromJson(i));
        }
      }
    }, (r) {});
    return list;
  }

  @override
  Future<List<AddressModel>> getLocalBodyByDistrict(String districtID) async {
    Either<dynamic, FailureState> response =
        await getIt<BaseApiRequest>().getResponse(
      endPoint: '$GET_MUNICIPALITY_BY_DISTRICT_ID/$districtID',
      apiMethods: ApiMethods.get,
      queryParams: {
        "parent_id": districtID,
      },
    );

    List<AddressModel> list = [];
    response.fold((l) {
      var data = (l.data as Map)['data'] is List ? (l.data as Map)['data'] : [];

      if (data != null) {
        for (var i in data) {
          list.add(AddressModel.fromJson(i));
        }
      }
    }, (r) {});
    return list;
  }

  @override
  Future<List<AddressModel>> getProvince() async {
    Either<dynamic, FailureState> response =
        await getIt<BaseApiRequest>().getResponse(
      endPoint: GET_PROVINCES,
      apiMethods: ApiMethods.get,
    );

    List<AddressModel> list = [];
    response.fold((l) {
      var data = (l.data as Map)['data'] is List ? (l.data as Map)['data'] : [];
      if (data != null) {
        for (var i in data) {
          list.add(AddressModel.fromJson(i));
        }
      }
    }, (r) {});
    return list;
  }

  @override
  FutureDynamicFailure getSifarishDetail(String sifarsishId) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: '$SIFARISH_DETAIL/$sifarsishId',
      apiMethods: ApiMethods.get,
    );
  }

  @override
  FutureDynamicFailure getSifarisInfoList() {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: GET_SIFARIS_INFO,
      apiMethods: ApiMethods.get,
    );
  }

  /// for Payment Check sifaris
  @override
  FutureDynamicFailure getSifarisPaymentCheck({
    required String appliedSifarishId,
  }) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: GET_SIFARIS_PAYMENT_CHECK,
      apiMethods: ApiMethods.get,
      queryParams: {
        "appliedSifarish_id": appliedSifarishId,
      },
    );
  }

  /// for Payment Check sifaris
  @override
  FutureDynamicFailure getSifarisPaymentVerify({
    required String appliedSifarishId,
    required String refId,
    required String transactionId,
    required String amount,
    required String eCode,
  }) {
    Map<String, dynamic> body = {
      "appliedSifarish_id": appliedSifarishId,
      "epaycode": eCode.toUpperCase(),
      "amount": amount,
      "transaction_id": transactionId,
      "reference_id": refId,
    };
    return getIt<BaseApiRequest>().getResponse(
      endPoint: GET_SIFARIS_PAYMENT_VERIFY,
      apiMethods: ApiMethods.post,
      body: body,
      options: dio.Options(
          // headers: getHeaders(),

          ),
    );
    // decodeApiResponseUtils(
    //   _apiManager.dio!.post(
    //     GET_SIFARIS_PAYMENT_VERIFY,
    //     data: body,
    //     options: dio.Options(headers: getHeaders()),
    //   ),
    // );
  }

// ================= Land House Info From Core Tax System =========================
  @override
  FutureDynamicFailure fetchLandInfo({required int kittaNo}) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _landInfo,
      apiMethods: ApiMethods.get,
      queryParams: {
        "kitta_no": kittaNo,
      },
    );
  }

  @override
  FutureDynamicFailure fetchHouseInfo({required int houseNo}) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _houseInfo,
      apiMethods: ApiMethods.get,
      queryParams: {
        "house_no": houseNo,
      },
    );
  }
}
