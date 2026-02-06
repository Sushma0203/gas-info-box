import 'package:gas_flutter/core/type_def/app_type_def.dart';

abstract class SifarisProfileInterface {
  FutureDynamicFailure fetchProfile();
  FutureDynamicFailure fetchProvience();
  FutureDynamicFailure fetchDistrict();
  FutureDynamicFailure filterDistrict({required int provinceId});

  FutureDynamicFailure fetchLocalBody();
  FutureDynamicFailure filterLocalBody({required int districtId});
  FutureDynamicFailure fetchRelationList();
  // FutureDynamicFailure updateProfileInfo(
  //     {required SifarishLinkPostModel profileDataModel});
  // FutureDynamicFailure updateRelativeInfo(
  //     {required SifarishLinkPostModel relativeInfoModel});
  // FutureDynamicFailure addRelativeInfo(
  //     {required SifarishLinkPostModel relativeInfoModel});
}
