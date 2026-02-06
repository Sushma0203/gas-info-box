import 'package:gas_flutter/feature/e_sifarish/model/sifaris_info_model.dart';

class FilterSifarisModel {
  String? fromDateOfRegistration;
  String? byDateOfRegistraion;
  SifarisInfoModel? sifarisType;

  FilterSifarisModel({
    this.fromDateOfRegistration,
    this.byDateOfRegistraion,
    this.sifarisType,
  });
}
