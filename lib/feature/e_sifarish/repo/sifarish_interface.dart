import 'package:dartz/dartz.dart';
import 'package:gas_flutter/core/type_def/app_type_def.dart';
import 'package:gas_flutter/feature/e_sifarish/model/profile_model/address_model.dart';

import '../model/filter_sifaris_model.dart';

abstract class SifarishRepo {
  FutureDynamicFailure fetchSifarisList();
  FutureDynamicFailure sifarishCount();

  FutureDynamicFailure filterSifarisList(FilterSifarisModel filterSifarisModel);

  FutureDynamicFailure fetchSifarishType();
  FutureDynamicFailure fetchSifarishSubtypeType(String id);
  FutureDynamicFailure fetchSifarishDynamicForm(String id);
  FutureDynamicFailure applySifaris(Map<String, dynamic> body);
  Future<List<AddressModel>> getProvince();
  Future<List<AddressModel>> getDistrictByProvinceId(String provinceId);
  Future<List<AddressModel>> getLocalBodyByDistrict(String districtID);
  FutureDynamicFailure getSifarishDetail(String sifarsishId);
  FutureDynamicFailure getSifarisInfoList();
  FutureDynamicFailure getSifarisPaymentCheck({
    required String appliedSifarishId,
  });
  FutureDynamicFailure getSifarisPaymentVerify({
    required String appliedSifarishId,
    required String refId,
    required String transactionId,
    required String amount,
    required String eCode,
  });

  FutureDynamicFailure fetchHouseInfo({required int houseNo});
  FutureDynamicFailure fetchLandInfo({required int kittaNo});
}
