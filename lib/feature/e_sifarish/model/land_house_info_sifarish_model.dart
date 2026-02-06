import 'package:gas_flutter/feature/e_sifarish/model/sifarish_form_module.dart';

class LandInfoSifarishModel {
  int? landId;
  String? kittaNo;
  String? landArea;
  int? landMeasuringUnit;
  Fields? houseInfo;

  LandInfoSifarishModel.fromJson(Map<String, dynamic> json) {
    landId = json['land_id'];
    kittaNo = json['kitta_number'];
    landArea = json['area_sqft'];
    landMeasuringUnit = json['land_measuring_unit_id'];
    houseInfo =
        json['house_info'] != null ? Fields.fromJson(json['house_info']) : null;
  }
}

class HouseInfoSifarishModel {
  int? houseId;
  String? constructionDateBs;
  String? houseArea;
  Fields? houseFloorInfo;

  HouseInfoSifarishModel.fromJson(Map<String, dynamic> json) {
    houseId = json['house_id'];
    constructionDateBs = json['construction_date_bs'];
    houseArea = json['area_in_sqft'];
    houseFloorInfo = json['house_floor_info'] != null
        ? Fields.fromJson(json['house_floor_info'])
        : null;
  }
}
