// import 'dart:io';
// import 'package:dio/dio.dart';

// class KycRequest {
//   final String fullName;
//   final String fullNameNp;
//   final String fatherNameEn;
//   final String fatherNameNp;
//   final String motherNameEn;
//   final String motherNameNp;
//   final String grandFatherEn;
//   final String grandFatherNp;
//   final String phone;
//   // final DateTime dob;
//   final String permAddr;
//   final String permCity;
//   final String permZip;
//   final String tempAddr;
//   final String tempCity;
//   final String tempZip;
//   final String citizenshipNo;

//   /// ISO date string: YYYY-MM-DD
//   final String citizenIssuedDate;
//   final String citizenIssuedDistrict;

//   /// local file paths
//   final String docFrontPath;
//   final String docBackPath;

//   KycRequest({
//     required this.fullName,
//     required this.fullNameNp,
//     required this.fatherNameEn,
//     required this.fatherNameNp,
//     required this.motherNameEn,
//     required this.motherNameNp,
//     required this.grandFatherEn,
//     required this.grandFatherNp,
//     required this.phone,
//     // required this.dob,
//     required this.permAddr,
//     required this.permCity,
//     required this.permZip,
//     required this.tempAddr,
//     required this.tempCity,
//     required this.tempZip,
//     required this.citizenshipNo,
//     required this.citizenIssuedDate,
//     required this.citizenIssuedDistrict,
//     required this.docFrontPath,
//     required this.docBackPath,
//   });

//   // Creates a KycRequest from API JSON
//   factory KycRequest.fromJson(Map<String, dynamic> json) {
//     return KycRequest(
//       fullName: json['fullname_en'] ?? '',
//       fullNameNp: json['fullname_np'] ?? '',
//       fatherNameEn: json['father_name_en'] ?? '',
//       fatherNameNp: json['father_name_np'] ?? '',
//       motherNameEn: json['mother_name_en'] ?? '',
//       motherNameNp: json['mother_name_np'] ?? '',
//       grandFatherEn: json['grandfather_name_en'] ?? '',
//       grandFatherNp: json['grandfather_name_np'] ?? '',
//       phone: json['phone'] ?? '',
//       permAddr: json['perm_addr'] ?? '',
//       permCity: json['perm_city'] ?? '',
//       permZip: json['perm_zip'] ?? '',
//       tempAddr: json['temp_addr'] ?? '',
//       tempCity: json['temp_city'] ?? '',
//       tempZip: json['temp_zip'] ?? '',
//       citizenshipNo: json['citizenship_number'] ?? '',
//       citizenIssuedDate: json['citizenship_issued_date_bs'] ?? '',
//       citizenIssuedDistrict:
//           json['citizenship_issued_district_id']?.toString() ?? '',
//       docFrontPath: json['ctzn_front'] ?? '',
//       docBackPath: json['ctzn_back'] ?? '',
//     );
//   }

//   /// Builds FormData for multipart upload
//   toJson() {
//     final map = <String, dynamic>{
//       'fullname_en': fullName,
//       'fullname_np': fullNameNp,
//       'father_name_en': fatherNameEn,
//       'father_name_np': fatherNameNp,
//       'mother_name_en': motherNameEn,
//       'mother_name_np': motherNameNp,
//       'grandfather_name_en': grandFatherEn,
//       'grandfather_name_np': grandFatherNp,
//       // 'phone': phone,
//       // 'dob': dob.toIso8601String().split('T').first, // YYYY-MM-DD
//       // 'permAddr': permAddr,
//       // 'permCity': permCity,
//       // 'permZip': permZip,
//       // 'tempAddr': tempAddr,
//       // 'tempCity': tempCity,
//       // 'tempZip': tempZip,
//       'citizenship_number': citizenshipNo,
//       'citizenship_issued_date_bs': citizenIssuedDate, // already YYYY-MM-DD
//       'citizenship_issued_district_id': 2055,
//       // files
//       // 'docFront': await MultipartFile.fromFile(
//       //   docFrontPath,
//       //   filename: _basename(docFrontPath),
//       // ),
//       'ctzn_front': docFrontPath,
//       // 'docBack': await MultipartFile.fromFile(
//       //   docBackPath,
//       //   filename: _basename(docBackPath),
//       // ),
//       'ctzn_back': docBackPath,
//     };

//     return map;
//   }

//   static String _basename(String p) => File(p).uri.pathSegments.isNotEmpty
//       ? File(p).uri.pathSegments.last
//       : 'file';
// }

class KycRequest {
  //   /// local file paths

  int? id;
  int? palikaId;
  dynamic clientWard;
  dynamic applicantId;
  bool? isTaxpayer;
  dynamic taxpayerCode;
  dynamic taxpayerId;
  dynamic taxpayerType;
  dynamic firstNameEn;
  dynamic middleNameEn;
  dynamic lastNameEn;
  dynamic firstNameNp;
  dynamic middleNameNp;
  dynamic lastNameNp;
  dynamic genderId;
  dynamic dobBs;
  dynamic dobAd;
  dynamic email;
  dynamic mobiles;
  dynamic phones;
  dynamic panNo;
  dynamic religionId;
  dynamic occupationId;
  dynamic motherTongueId;
  dynamic countryId;
  dynamic nationalityId;
  bool? isSlum;
  bool? isDisability;
  dynamic newPermanentProvinceId;
  dynamic newPermanentProvinceNameNp;
  dynamic newPermanentProvinceNameEn;

  dynamic newPermanentDistrictId;
  dynamic newPermanentDistrictNameNp;
  dynamic newPermanentDistrictNameEn;
  dynamic newPermanentVdcMunId;
  dynamic newPermanentVdcMunNameNp;
  dynamic newPermanentVdcMunNameEn;

  dynamic newPermanentWardNo;
  dynamic permanentStreetName;
  dynamic permanentHouseNo;
  dynamic permanentZoneId;
  dynamic permanentDistrictId;
  dynamic permanentVdcMunId;
  dynamic permanentWardNo;
  dynamic tempZoneId;
  dynamic tempProvinceNameNp;
  dynamic tempProvinceNameEn;
  dynamic tempDistrictId;
  dynamic tempDistrictNameNp;
  dynamic tempDistrictNameEn;
  dynamic tempVdcMunId;
  dynamic tempVdcMunNameNp;
  dynamic tempVdcMunNameEn;
  dynamic tempWardNo;
  dynamic tempStreetName;
  dynamic tempHouseNo;
  dynamic newTempProvinceId;
  dynamic newTempDistrictId;
  dynamic newTempVdcMunId;
  dynamic newTempWardNo;
  dynamic birthLocation;
  dynamic birthLocationEn;
  dynamic permanentStreetNameEn;
  String? citizenshipNumber;
  dynamic citizenshipIssuedDateAd;
  String? citizenshipIssuedDateBs;
  String? citizenshipIssuedDistrictId;
  String? citizenshipIssuedDistrictEn;
  String? citizenshipIssuedDistrictNp;
  dynamic voterCardNumber;
  dynamic voterCardIssuedDateAd;
  dynamic voterCardIssuedDateBs;
  dynamic voterCardIssuedDistrictId;
  dynamic passportNumber;
  dynamic passportIssuedDateAd;
  dynamic passportIssuedDateBs;
  dynamic passportIssuedDistrictId;
  dynamic otherDetails;
  dynamic mailAddress;
  dynamic remarks;
  bool? status;
  dynamic otp;
  dynamic otpCount;
  bool? isVerified;
  dynamic userId;
  bool? fromNagarikApp;
  String? createdAt;
  String? updatedAt;
  dynamic createdBy;
  dynamic updatedBy;
  dynamic licenceNo;
  dynamic isMinor;
  dynamic fromUserApp;
  dynamic birthRegistrationNo;
  dynamic maritalStatus;
  dynamic appliedBy;
  dynamic newIid;
  int? applicantTypeId;
  dynamic tempStreetNameEn;
  dynamic fromDoitApp;
  String? thirdPartyApp;
  dynamic image;
  dynamic imagePath;
  dynamic isForeign;
  dynamic signature;
  dynamic signaturePath;
  String? fullnameNp;
  String? fullnameEn;
  dynamic nationalIdcardNo;
  int? infoboxUserId;
  String? citizenshipFront;
  String? citizenshipBack;
  List<Relatives>? relatives;

  KycRequest(
      {this.id,
      this.palikaId,
      this.clientWard,
      this.applicantId,
      this.isTaxpayer,
      this.taxpayerCode,
      this.taxpayerId,
      this.taxpayerType,
      this.firstNameEn,
      this.middleNameEn,
      this.lastNameEn,
      this.firstNameNp,
      this.middleNameNp,
      this.lastNameNp,
      this.genderId,
      this.dobBs,
      this.dobAd,
      this.email,
      this.mobiles,
      this.phones,
      this.panNo,
      this.religionId,
      this.occupationId,
      this.motherTongueId,
      this.countryId,
      this.nationalityId,
      this.isSlum,
      this.isDisability,
      this.newPermanentProvinceId,
      this.newPermanentDistrictId,
      this.newPermanentVdcMunId,
      this.newPermanentWardNo,
      this.permanentStreetName,
      this.permanentHouseNo,
      this.permanentZoneId,
      this.permanentDistrictId,
      this.permanentVdcMunId,
      this.permanentWardNo,
      this.tempZoneId,
      this.tempDistrictId,
      this.tempVdcMunId,
      this.tempWardNo,
      this.tempStreetName,
      this.tempHouseNo,
      this.newTempProvinceId,
      this.newTempDistrictId,
      this.newTempVdcMunId,
      this.newTempWardNo,
      this.birthLocation,
      this.birthLocationEn,
      this.permanentStreetNameEn,
      this.citizenshipNumber,
      this.citizenshipIssuedDateAd,
      this.citizenshipIssuedDateBs,
      this.citizenshipIssuedDistrictId,
      this.citizenshipIssuedDistrictEn,
      this.citizenshipIssuedDistrictNp,
      this.voterCardNumber,
      this.voterCardIssuedDateAd,
      this.voterCardIssuedDateBs,
      this.voterCardIssuedDistrictId,
      this.passportNumber,
      this.passportIssuedDateAd,
      this.passportIssuedDateBs,
      this.passportIssuedDistrictId,
      this.otherDetails,
      this.mailAddress,
      this.remarks,
      this.status,
      this.otp,
      this.otpCount,
      this.isVerified,
      this.userId,
      this.fromNagarikApp,
      this.createdAt,
      this.updatedAt,
      this.createdBy,
      this.updatedBy,
      this.licenceNo,
      this.isMinor,
      this.fromUserApp,
      this.birthRegistrationNo,
      this.maritalStatus,
      this.appliedBy,
      this.newIid,
      this.applicantTypeId,
      this.tempStreetNameEn,
      this.fromDoitApp,
      this.thirdPartyApp,
      this.image,
      this.imagePath,
      this.isForeign,
      this.signature,
      this.signaturePath,
      this.fullnameNp,
      this.fullnameEn,
      this.nationalIdcardNo,
      this.infoboxUserId,
      this.citizenshipFront,
      this.citizenshipBack,
      this.relatives});

  KycRequest.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    palikaId = json['palika_id'];
    clientWard = json['client_ward'];
    applicantId = json['applicant_id'];
    isTaxpayer = json['is_taxpayer'];
    taxpayerCode = json['taxpayer_code'];
    taxpayerId = json['taxpayer_id'];
    taxpayerType = json['taxpayer_type'];
    firstNameEn = json['first_name_en'];
    middleNameEn = json['middle_name_en'];
    lastNameEn = json['last_name_en'];
    firstNameNp = json['first_name_np'];
    middleNameNp = json['middle_name_np'];
    lastNameNp = json['last_name_np'];
    genderId = json['gender_id'];
    dobBs = json['dob_bs'];
    dobAd = json['dob_ad'];
    email = json['email'];
    mobiles = json['mobiles'];
    phones = json['phones'];
    panNo = json['pan_no'];
    religionId = json['religion_id'];
    occupationId = json['occupation_id'];
    motherTongueId = json['mother_tongue_id'];
    countryId = json['country_id'];
    nationalityId = json['nationality_id'];
    isSlum = json['is_slum'];
    isDisability = json['is_disability'];
    newPermanentProvinceId = json['new_permanent_province_id'] ?? 2005;
    newPermanentProvinceNameEn = json['permanent_province_en'] ?? '';
    newPermanentProvinceNameNp = json['permanent_province_np'] ?? '';
    newPermanentDistrictId = json['new_permanent_district_id'] ?? 2055;
    newPermanentDistrictNameNp = json['permanent_district_np'] ?? '';
    newPermanentDistrictNameEn = json['permanent_district_en'] ?? '';
    newPermanentVdcMunId = json['new_permanent_vdc_mun_id'] ?? 2323;
    newPermanentVdcMunNameNp = json['permanent_vdcmun_np'] ?? '';
    newPermanentVdcMunNameEn = json['permanent_vdcmun_en'] ?? '';
    newPermanentWardNo = json['new_permanent_ward_no'] ?? 01;
    permanentStreetName = json['permanent_street_name'];
    permanentHouseNo = json['permanent_house_no'];
    permanentZoneId = json['permanent_zone_id'];
    permanentDistrictId = json['permanent_district_id'];
    permanentVdcMunId = json['permanent_vdc_mun_id'];
    permanentWardNo = json['permanent_ward_no'];
    tempZoneId = json['temp_zone_id'];
    tempDistrictId = json['temp_district_id'];
    tempVdcMunId = json['temp_vdc_mun_id'];
    tempWardNo = json['temp_ward_no'];
    tempStreetName = json['temp_street_name'];
    tempHouseNo = json['temp_house_no'];
    newTempProvinceId = json['new_temp_province_id'] ?? 2005;
    newTempProvinceId = json['new_temp_province_id'] ?? 2005;
    tempProvinceNameEn = json['temporary_province_en'] ?? '';
    tempProvinceNameNp = json['temporary_province_np'] ?? '';

    newTempDistrictId = json['new_temp_district_id'] ?? 2055;
    tempDistrictNameNp = json['temporary_district_np'] ?? '';
    tempDistrictNameEn = json['temporary_district_en'] ?? '';
    newTempVdcMunId = json['new_temp_vdc_mun_id'] ?? 2323;
    tempVdcMunNameNp = json['temporary_vdcmun_np'] ?? '';
    tempVdcMunNameEn = json['temporary_vdcmun_en'] ?? '';
    newTempWardNo = json['new_temp_ward_no'] ?? 01;
    birthLocation = json['birth_location'];
    birthLocationEn = json['birth_location_en'];
    permanentStreetNameEn = json['permanent_street_name_en'];
    citizenshipNumber = json['citizenship_number'];
    citizenshipIssuedDateAd = json['citizenship_issued_date_ad'];
    citizenshipIssuedDateBs = json['citizenship_issued_date_bs'];
    citizenshipIssuedDistrictId = json['citizenship_issued_district_id'];
    citizenshipIssuedDistrictEn = json['citizenship_issued_district_en'];
    citizenshipIssuedDistrictNp = json['citizenship_issued_district_np'];
    voterCardNumber = json['voter_card_number'];
    voterCardIssuedDateAd = json['voter_card_issued_date_ad'];
    voterCardIssuedDateBs = json['voter_card_issued_date_bs'];
    voterCardIssuedDistrictId = json['voter_card_issued_district_id'];
    passportNumber = json['passport_number'];
    passportIssuedDateAd = json['passport_issued_date_ad'];
    passportIssuedDateBs = json['passport_issued_date_bs'];
    passportIssuedDistrictId = json['passport_issued_district_id'];
    otherDetails = json['other_details'];
    mailAddress = json['mail_address'];
    remarks = json['remarks'];
    status = json['status'];
    otp = json['otp'];
    otpCount = json['otp_count'];
    isVerified = json['is_verified'];
    userId = json['user_id'];
    fromNagarikApp = json['from_nagarik_app'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    createdBy = json['created_by'];
    updatedBy = json['updated_by'];
    licenceNo = json['licence_no'];
    isMinor = json['is_minor'];
    fromUserApp = json['from_user_app'];
    birthRegistrationNo = json['birth_registration_no'];
    maritalStatus = json['marital_status'];
    appliedBy = json['applied_by'];
    newIid = json['new_iid'];
    applicantTypeId = json['applicant_type_id'];
    tempStreetNameEn = json['temp_street_name_en'];
    fromDoitApp = json['from_doit_app'];
    thirdPartyApp = json['third_party_app'];
    image = json['image'];
    imagePath = json['image_path'];
    isForeign = json['is_foreign'];
    signature = json['signature'];
    signaturePath = json['signature_path'];
    fullnameNp = json['fullname_np'];
    fullnameEn = json['fullname_en'];
    nationalIdcardNo = json['national_idcard_no'];
    infoboxUserId = json['infobox_user_id'];
    citizenshipFront = json['citizenship_front'];
    citizenshipBack = json['citizenship_back'];
    if (json['relatives'] != null) {
      relatives = <Relatives>[];
      json['relatives'].forEach((v) {
        relatives!.add(Relatives.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (id != null) data['id'] = id;
    if (palikaId != null) data['palika_id'] = palikaId;
    if (clientWard != null) data['client_ward'] = clientWard;
    if (applicantId != null) data['applicant_id'] = applicantId;
    if (isTaxpayer != null) data['is_taxpayer'] = isTaxpayer;
    if (taxpayerCode != null) data['taxpayer_code'] = taxpayerCode;
    if (taxpayerId != null) data['taxpayer_id'] = taxpayerId;
    if (taxpayerType != null) data['taxpayer_type'] = taxpayerType;
    if (firstNameEn != null) data['first_name_en'] = firstNameEn;
    if (middleNameEn != null) data['middle_name_en'] = middleNameEn;
    if (lastNameEn != null) data['last_name_en'] = lastNameEn;
    if (firstNameNp != null) data['first_name_np'] = firstNameNp;
    if (middleNameNp != null) data['middle_name_np'] = middleNameNp;
    if (lastNameNp != null) data['last_name_np'] = lastNameNp;
    if (genderId != null) data['gender_id'] = genderId;
    if (dobBs != null) data['dob_bs'] = dobBs;
    if (dobAd != null) data['dob_ad'] = dobAd;
    if (email != null) data['email'] = email;
    if (mobiles != null) data['mobiles'] = mobiles;
    if (phones != null) data['phones'] = phones;
    if (panNo != null) data['pan_no'] = panNo;
    if (religionId != null) data['religion_id'] = religionId;
    if (occupationId != null) data['occupation_id'] = occupationId;
    if (motherTongueId != null) data['mother_tongue_id'] = motherTongueId;
    if (countryId != null) data['country_id'] = countryId;
    if (nationalityId != null) data['nationality_id'] = nationalityId;
    if (isSlum != null) data['is_slum'] = isSlum;
    if (isDisability != null) data['is_disability'] = isDisability;
    if (newPermanentProvinceId != null) {
      data['new_permanent_province_id'] = newPermanentProvinceId;
    }
    if (newPermanentDistrictId != null) {
      data['new_permanent_district_id'] = newPermanentDistrictId;
    }
    if (newPermanentVdcMunId != null) {
      data['new_permanent_vdc_mun_id'] = newPermanentVdcMunId;
    }
    if (newPermanentWardNo != null) {
      data['new_permanent_ward_no'] = newPermanentWardNo;
    }
    if (permanentStreetName != null) {
      data['permanent_street_name'] = permanentStreetName;
    }
    if (permanentHouseNo != null) data['permanent_house_no'] = permanentHouseNo;
    if (permanentZoneId != null) data['permanent_zone_id'] = permanentZoneId;
    if (permanentDistrictId != null) {
      data['permanent_district_id'] = permanentDistrictId;
    }
    if (permanentVdcMunId != null) {
      data['permanent_vdc_mun_id'] = permanentVdcMunId;
    }
    if (permanentWardNo != null) data['permanent_ward_no'] = permanentWardNo;
    if (tempZoneId != null) data['temp_zone_id'] = tempZoneId;
    if (tempDistrictId != null) data['temp_district_id'] = tempDistrictId;
    if (tempVdcMunId != null) data['temp_vdc_mun_id'] = tempVdcMunId;
    if (tempWardNo != null) data['temp_ward_no'] = tempWardNo;
    if (tempStreetName != null) data['temp_street_name'] = tempStreetName;
    if (tempHouseNo != null) data['temp_house_no'] = tempHouseNo;
    if (newTempProvinceId != null) {
      data['new_temp_province_id'] = newTempProvinceId;
    }
    if (newTempDistrictId != null) {
      data['new_temp_district_id'] = newTempDistrictId;
    }
    if (newTempVdcMunId != null) data['new_temp_vdc_mun_id'] = newTempVdcMunId;
    if (newTempWardNo != null) data['new_temp_ward_no'] = newTempWardNo;
    if (birthLocation != null) data['birth_location'] = birthLocation;
    if (birthLocationEn != null) data['birth_location_en'] = birthLocationEn;
    if (permanentStreetNameEn != null) {
      data['permanent_street_name_en'] = permanentStreetNameEn;
    }
    if (citizenshipNumber != null) {
      data['citizenship_number'] = citizenshipNumber;
    }
    if (citizenshipIssuedDateAd != null) {
      data['citizenship_issued_date_ad'] = citizenshipIssuedDateAd;
    }
    if (citizenshipIssuedDateBs != null) {
      data['citizenship_issued_date_bs'] = citizenshipIssuedDateBs;
    }
    // if (citizenshipIssuedDistrictId != null) {
    data['citizenship_issued_district_id'] = 20 ?? citizenshipIssuedDistrictId;
    // }
      if (citizenshipIssuedDistrictEn!= null) {
      data['citizenship_issued_district_en'] = citizenshipIssuedDistrictEn;
    }
      if (citizenshipIssuedDistrictNp != null) {
      data['citizenship_issued_district_np'] = citizenshipIssuedDistrictNp;
    }
    if (voterCardNumber != null) data['voter_card_number'] = voterCardNumber;
    if (voterCardIssuedDateAd != null) {
      data['voter_card_issued_date_ad'] = voterCardIssuedDateAd;
    }
    if (voterCardIssuedDateBs != null) {
      data['voter_card_issued_date_bs'] = voterCardIssuedDateBs;
    }
    if (voterCardIssuedDistrictId != null) {
      data['voter_card_issued_district_id'] = voterCardIssuedDistrictId;
    }
    if (passportNumber != null) data['passport_number'] = passportNumber;
    if (passportIssuedDateAd != null) {
      data['passport_issued_date_ad'] = passportIssuedDateAd;
    }
    if (passportIssuedDateBs != null) {
      data['passport_issued_date_bs'] = passportIssuedDateBs;
    }
    if (passportIssuedDistrictId != null) {
      data['passport_issued_district_id'] = passportIssuedDistrictId;
    }
    if (otherDetails != null) data['other_details'] = otherDetails;
    if (mailAddress != null) data['mail_address'] = mailAddress;
    if (remarks != null) data['remarks'] = remarks;
    if (status != null) data['status'] = status;
    if (otp != null) data['otp'] = otp;
    if (otpCount != null) data['otp_count'] = otpCount;
    if (isVerified != null) data['is_verified'] = isVerified;
    if (userId != null) data['user_id'] = userId;
    if (fromNagarikApp != null) data['from_nagarik_app'] = fromNagarikApp;
    if (createdAt != null) data['created_at'] = createdAt;
    if (updatedAt != null) data['updated_at'] = updatedAt;
    if (createdBy != null) data['created_by'] = createdBy;
    if (updatedBy != null) data['updated_by'] = updatedBy;
    if (licenceNo != null) data['licence_no'] = licenceNo;
    if (isMinor != null) data['is_minor'] = isMinor;
    if (fromUserApp != null) data['from_user_app'] = fromUserApp;
    if (birthRegistrationNo != null) {
      data['birth_registration_no'] = birthRegistrationNo;
    }
    if (maritalStatus != null) data['marital_status'] = maritalStatus;
    if (appliedBy != null) data['applied_by'] = appliedBy;
    if (newIid != null) data['new_iid'] = newIid;
    if (applicantTypeId != null) data['applicant_type_id'] = applicantTypeId;
    if (tempStreetNameEn != null) {
      data['temp_street_name_en'] = tempStreetNameEn;
    }
    if (fromDoitApp != null) data['from_doit_app'] = fromDoitApp;
    if (thirdPartyApp != null) data['third_party_app'] = thirdPartyApp;
    if (image != null) data['image'] = image;
    if (imagePath != null) data['image_path'] = imagePath;
    if (isForeign != null) data['is_foreign'] = isForeign;
    if (signature != null) data['signature'] = signature;
    if (signaturePath != null) data['signature_path'] = signaturePath;
    if (fullnameNp != null) data['fullname_np'] = fullnameNp;
    if (fullnameEn != null) data['fullname_en'] = fullnameEn;
    if (nationalIdcardNo != null) data['national_idcard_no'] = nationalIdcardNo;
    if (infoboxUserId != null) data['infobox_user_id'] = infoboxUserId;
    if (citizenshipFront != null) data['ctzn_front'] = citizenshipFront;
    if (citizenshipBack != null) data['ctzn_back'] = citizenshipBack;

    // citizenship_issued_district_id

    if (relatives != null) {
      for (var item in relatives!) {
        if (item.keyEn != null) {
          data['${item.keyEn}'] = item.fullnameEn;
        }
        if (item.keyNp != null) {
          data['${item.keyNp}'] = item.fullnameNp;
        }
      }
      // data['relatives'] = relatives!.map((v) => v.toJson()).toList();
    }
    print("KYC toJson: $data");

    return data;
  }
}

class Relatives {
  int? relationId;
  String? relationNameNp;
  String? relationNameEn;
  String? fullnameNp;
  String? fullnameEn;
  dynamic dobBs;
  dynamic phone;
  dynamic email;
  String? keyNp;
  String? keyEn;

  Relatives(
      {this.relationId,
      this.relationNameNp,
      this.relationNameEn,
      this.fullnameNp,
      this.fullnameEn,
      this.dobBs,
      this.phone,
      this.email,
      this.keyNp,
      this.keyEn});

  Relatives.fromJson(Map<String, dynamic> json) {
    relationId = json['relation_id'];
    relationNameNp = json['relation_name_np'];
    relationNameEn = json['relation_name_en'];
    fullnameNp = json['fullname_np'];
    fullnameEn = json['fullname_en'];
    dobBs = json['dob_bs'];
    phone = json['phone'];
    email = json['email'];
    keyNp = json['key'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['relation_id'] = relationId;
    data['relation_name_np'] = relationNameNp;
    data['relation_name_en'] = relationNameEn;
    data['fullname_np'] = fullnameNp;
    data['fullname_en'] = fullnameEn;
    data['dob_bs'] = dobBs;
    data['phone'] = phone;
    data['email'] = email;
    return data;
  }
}
