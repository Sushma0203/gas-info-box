class ProfileDataModel {
  bool? isTaxpayer;
  dynamic taxpayerCode;
  dynamic newIid;
  String? firstNameEn;
  dynamic middleNameEn;
  String? lastNameEn;
  String? firstNameNp;
  dynamic middleNameNp;
  String? lastNameNp;
  int? genderId;
  String? dobBs;
  String? dobAd;
  String? email;
  String? mobiles;
  dynamic phones;
  dynamic panNo;
  dynamic religionId;
  dynamic occupationId;
  dynamic motherTongueId;
  dynamic countryId;
  dynamic nationalityId;
  bool? isSlum;
  bool? isDisability;
  int? newPermanentProvinceId;
  int? newPermanentDistrictId;
  int? newPermanentVdcMunId;
  dynamic newPermanentWardNo;
  String? permanentStreetName;
  dynamic permanentStreetNameEn;
  dynamic permanentHouseNo;
  int? permanentZoneId;
  int? permanentDistrictId;
  int? permanentVdcMunId;
  dynamic permanentWardNo;
  dynamic tempZoneId;
  dynamic tempDistrictId;
  dynamic tempVdcMunId;
  dynamic tempWardNo;
  dynamic tempStreetName;
  dynamic tempStreetNameEn;
  dynamic tempHouseNo;
  dynamic newTempProvinceId;
  dynamic newTempDistrictId;
  dynamic newTempVdcMunId;
  dynamic newTempWardNo;
  dynamic birthRegistrationNo;
  bool? isMinor;
  String? birthLocation;
  String? birthLocationEn;
  String? citizenshipNumber;
  String? citizenshipIssuedDateAd;
  String? citizenshipIssuedDateBs;
  String? citizenshipIssuedDistrictId;
  dynamic voterCardNumber;
  dynamic voterCardIssuedDateAd;
  dynamic voterCardIssuedDateBs;
  dynamic voterCardIssuedDistrictId;
  dynamic passportNumber;
  dynamic passportIssuedDateAd;
  dynamic passportIssuedDateBs;
  dynamic passportIssuedDistrictId;
  dynamic licenceNo;
  int? maritalStatus;

  /// for relatives information additional
  int? id;
  int? clientId;
  int? applicantId;
  int? relationId;
  dynamic ethnicityId;
  bool? hasForeignResidencePermit;
  dynamic residenceCountryId;
  dynamic residenceTakenDateAd;
  dynamic residenceTakenDateBs;
  dynamic hasAppliedForForeignResidencePermit;
  int? fedPermanentProvinceId;
  int? fedPermanentDistrictId;
  int? fedPermanentVdcMunId;
  dynamic fedPermanentWardNo;
  int? fedTempProvinceId;
  int? fedTempDistrictId;
  int? fedTempVdcMunId;
  int? fedTempWardNo;
  dynamic photoPath;
  dynamic approvalId;
  bool? isApproved;
  dynamic approvalStatusId;
  dynamic cancellationId;
  bool? isCancelled;
  dynamic relativeApplicantId;
  dynamic citizenshipNo;
  dynamic sonNo;
  dynamic daughterNo;
  bool? isDeath;
  dynamic taxPayerId;
  bool? status;
  String? createdAt;
  String? updatedAt;
  int? appliedBy;
  String? deathDateBs;
  String? deathDateAd;
  String? fullNameNp;
  String? fullNameEn;
  String? relation;
  String? relations;

  ProfileDataModel(
      {this.isTaxpayer,
      this.taxpayerCode,
      this.newIid,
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
      this.permanentStreetNameEn,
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
      this.tempStreetNameEn,
      this.tempHouseNo,
      this.newTempProvinceId,
      this.newTempDistrictId,
      this.newTempVdcMunId,
      this.newTempWardNo,
      this.birthRegistrationNo,
      this.isMinor,
      this.birthLocation,
      this.birthLocationEn,
      this.citizenshipNumber,
      this.citizenshipIssuedDateAd,
      this.citizenshipIssuedDateBs,
      this.citizenshipIssuedDistrictId,
      this.voterCardNumber,
      this.voterCardIssuedDateAd,
      this.voterCardIssuedDateBs,
      this.voterCardIssuedDistrictId,
      this.passportNumber,
      this.passportIssuedDateAd,
      this.passportIssuedDateBs,
      this.passportIssuedDistrictId,
      this.licenceNo,
      this.maritalStatus,

      /// for relatives information additional

      this.id,
      this.clientId,
      this.applicantId,
      this.relationId,
      this.ethnicityId,
      this.hasForeignResidencePermit,
      this.residenceCountryId,
      this.residenceTakenDateAd,
      this.residenceTakenDateBs,
      this.hasAppliedForForeignResidencePermit,
      this.fedPermanentProvinceId,
      this.fedPermanentDistrictId,
      this.fedPermanentVdcMunId,
      this.fedPermanentWardNo,
      this.fedTempProvinceId,
      this.fedTempDistrictId,
      this.fedTempVdcMunId,
      this.fedTempWardNo,
      this.photoPath,
      this.approvalId,
      this.isApproved,
      this.approvalStatusId,
      this.cancellationId,
      this.isCancelled,
      this.relativeApplicantId,
      this.citizenshipNo,
      this.sonNo,
      this.daughterNo,
      this.isDeath,
      this.taxPayerId,
      this.status,
      this.createdAt,
      this.updatedAt,
      this.appliedBy,
      this.deathDateBs,
      this.deathDateAd,
      this.fullNameNp,
      this.fullNameEn,
      this.relation,
      this.relations});

  ProfileDataModel.fromJson(Map<String, dynamic> json) {
    isTaxpayer = json['is_taxpayer'];
    taxpayerCode = json['taxpayer_code'];
    newIid = json['new_iid'];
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
    phones = json['phones'] ?? json['phone'];
    panNo = json['pan_no'];
    religionId = json['religion_id'];
    occupationId = json['occupation_id'];
    motherTongueId = json['mother_tongue_id'];
    countryId = json['country_id'];
    nationalityId = json['nationality_id'];
    isSlum = json['is_slum'];
    isDisability = json['is_disability'];
    newPermanentProvinceId = json['new_permanent_province_id'];
    newPermanentDistrictId = json['new_permanent_district_id'];
    newPermanentVdcMunId = json['new_permanent_vdc_mun_id'];
    newPermanentWardNo = json['new_permanent_ward_no'];
    permanentStreetName = json['permanent_street_name'];
    permanentStreetNameEn = json['permanent_street_name_en'];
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
    tempStreetNameEn = json['temp_street_name_en'];
    tempHouseNo = json['temp_house_no'];
    newTempProvinceId = json['new_temp_province_id'];
    newTempDistrictId = json['new_temp_district_id'];
    newTempVdcMunId = json['new_temp_vdc_mun_id'];
    newTempWardNo = json['new_temp_ward_no'];
    birthRegistrationNo = json['birth_registration_no'];
    isMinor = json['is_minor'];
    birthLocation = json['birth_location'];
    birthLocationEn = json['birth_location_en'];
    citizenshipNumber = json['citizenship_number'];
    citizenshipIssuedDateAd = json['citizenship_issued_date_ad'];
    citizenshipIssuedDateBs = json['citizenship_issued_date_bs'];
    citizenshipIssuedDistrictId = json['citizenship_issued_district_id'];
    voterCardNumber = json['voter_card_number'];
    voterCardIssuedDateAd = json['voter_card_issued_date_ad'];
    voterCardIssuedDateBs = json['voter_card_issued_date_bs'];
    voterCardIssuedDistrictId = json['voter_card_issued_district_id'];
    passportNumber = json['passport_number'];
    passportIssuedDateAd = json['passport_issued_date_ad'];
    passportIssuedDateBs = json['passport_issued_date_bs'];
    passportIssuedDistrictId = json['passport_issued_district_id'];
    licenceNo = json['licence_no'];
    maritalStatus = json['marital_status'];

    /// for relatives information additional
    id = json['id'];
    clientId = json['client_id'];
    applicantId = json['applicant_id'];
    relationId = json['relation_id'];
    ethnicityId = json['ethnicity_id'];
    hasForeignResidencePermit = json['has_foreign_residence_permit'];
    residenceCountryId = json['residence_country_id'];
    residenceTakenDateAd = json['residence_taken_date_ad'];
    residenceTakenDateBs = json['residence_taken_date_bs'];
    hasAppliedForForeignResidencePermit =
        json['has_applied_for_foreign_residence_permit'];
    fedPermanentProvinceId = json['fed_permanent_province_id'];
    fedPermanentDistrictId = json['fed_permanent_district_id'];
    fedPermanentVdcMunId = json['fed_permanent_vdc_mun_id'];
    fedPermanentWardNo = json['fed_permanent_ward_no'];
    fedTempProvinceId = json['fed_temp_province_id'];
    fedTempDistrictId = json['fed_temp_district_id'];
    fedTempVdcMunId = json['fed_temp_vdc_mun_id'];
    fedTempWardNo = json['fed_temp_ward_no'];
    photoPath = json['photo_path'];
    approvalId = json['approval_id'];
    isApproved = json['is_approved'];
    approvalStatusId = json['approval_status_id'];
    cancellationId = json['cancellation_id'];
    isCancelled = json['is_cancelled'];
    relativeApplicantId = json['relative_applicant_id'];
    occupationId = json['occupation_id'];
    citizenshipNo = json['citizenship_no'];
    sonNo = json['son_no'];
    daughterNo = json['daughter_no'];
    isDeath = json['is_death'];
    taxPayerId = json['tax_payer_id'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    appliedBy = json['applied_by'];
    deathDateBs = json['death_date_bs'];
    deathDateAd = json['death_date_ad'];
    fullNameNp = json['full_name_np'];
    fullNameEn = json['full_name_en'];
    relation = json['relation'];
    relations = json['relations'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['is_taxpayer'] = this.isTaxpayer;
    data['taxpayer_code'] = this.taxpayerCode;
    data['new_iid'] = this.newIid;
    data['first_name_en'] = this.firstNameEn;
    data['middle_name_en'] = this.middleNameEn;
    data['last_name_en'] = this.lastNameEn;
    data['first_name_np'] = this.firstNameNp;
    data['middle_name_np'] = this.middleNameNp;
    data['last_name_np'] = this.lastNameNp;
    data['gender_id'] = this.genderId;
    data['dob_bs'] = this.dobBs;
    data['dob_ad'] = this.dobAd;
    data['email'] = this.email;
    data['mobiles'] = this.mobiles;
    data['phones'] = this.phones;
    data['phone'] = this.phones;
    data['pan_no'] = this.panNo;
    data['religion_id'] = this.religionId;
    data['occupation_id'] = this.occupationId;
    data['mother_tongue_id'] = this.motherTongueId;
    data['country_id'] = this.countryId;
    data['nationality_id'] = this.nationalityId;
    data['is_slum'] = this.isSlum;
    data['is_disability'] = this.isDisability;
    data['new_permanent_province_id'] = this.newPermanentProvinceId;
    data['new_permanent_district_id'] = this.newPermanentDistrictId;
    data['new_permanent_vdc_mun_id'] = this.newPermanentVdcMunId;
    data['new_permanent_ward_no'] = this.newPermanentWardNo;
    data['permanent_street_name'] = this.permanentStreetName;
    data['permanent_street_name_en'] = this.permanentStreetNameEn;
    data['permanent_house_no'] = this.permanentHouseNo;
    data['permanent_zone_id'] = this.permanentZoneId;
    data['permanent_district_id'] = this.permanentDistrictId;
    data['permanent_vdc_mun_id'] = this.permanentVdcMunId;
    data['permanent_ward_no'] = this.permanentWardNo;
    data['temp_zone_id'] = this.tempZoneId;
    data['temp_district_id'] = this.tempDistrictId;
    data['temp_vdc_mun_id'] = this.tempVdcMunId;
    data['temp_ward_no'] = this.tempWardNo;
    data['temp_street_name'] = this.tempStreetName;
    data['temp_street_name_en'] = this.tempStreetNameEn;
    data['temp_house_no'] = this.tempHouseNo;
    data['new_temp_province_id'] = this.newTempProvinceId;
    data['new_temp_district_id'] = this.newTempDistrictId;
    data['new_temp_vdc_mun_id'] = this.newTempVdcMunId;
    data['new_temp_ward_no'] = this.newTempWardNo;
    data['birth_registration_no'] = this.birthRegistrationNo;
    data['is_minor'] = this.isMinor;
    data['birth_location'] = this.birthLocation;
    data['birth_location_en'] = this.birthLocationEn;
    data['citizenship_number'] = this.citizenshipNumber;
    data['citizenship_issued_date_ad'] = this.citizenshipIssuedDateAd;
    data['citizenship_issued_date_bs'] = this.citizenshipIssuedDateBs;
    data['citizenship_issued_district_id'] = this.citizenshipIssuedDistrictId;
    data['voter_card_number'] = this.voterCardNumber;
    data['voter_card_issued_date_ad'] = this.voterCardIssuedDateAd;
    data['voter_card_issued_date_bs'] = this.voterCardIssuedDateBs;
    data['voter_card_issued_district_id'] = this.voterCardIssuedDistrictId;
    data['passport_number'] = this.passportNumber;
    data['passport_issued_date_ad'] = this.passportIssuedDateAd;
    data['passport_issued_date_bs'] = this.passportIssuedDateBs;
    data['passport_issued_district_id'] = this.passportIssuedDistrictId;
    data['licence_no'] = this.licenceNo;
    data['marital_status'] = this.maritalStatus;

    /// for relatives information additional

    data['id'] = this.id;
    data['client_id'] = this.clientId;
    data['applicant_id'] = this.applicantId;
    data['relation_id'] = this.relationId;
    data['ethnicity_id'] = this.ethnicityId;
    data['has_foreign_residence_permit'] = this.hasForeignResidencePermit;
    data['residence_country_id'] = this.residenceCountryId;
    data['residence_taken_date_ad'] = this.residenceTakenDateAd;
    data['residence_taken_date_bs'] = this.residenceTakenDateBs;
    data['has_applied_for_foreign_residence_permit'] =
        this.hasAppliedForForeignResidencePermit;
    data['fed_permanent_province_id'] = this.fedPermanentProvinceId;
    data['fed_permanent_district_id'] = this.fedPermanentDistrictId;
    data['fed_permanent_vdc_mun_id'] = this.fedPermanentVdcMunId;
    data['fed_permanent_ward_no'] = this.fedPermanentWardNo;
    data['fed_temp_province_id'] = this.fedTempProvinceId;
    data['fed_temp_district_id'] = this.fedTempDistrictId;
    data['fed_temp_vdc_mun_id'] = this.fedTempVdcMunId;
    data['fed_temp_ward_no'] = this.fedTempWardNo;
    data['photo_path'] = this.photoPath;
    data['approval_id'] = this.approvalId;
    data['is_approved'] = this.isApproved;
    data['approval_status_id'] = this.approvalStatusId;
    data['cancellation_id'] = this.cancellationId;
    data['is_cancelled'] = this.isCancelled;
    data['relative_applicant_id'] = this.relativeApplicantId;
    data['citizenship_no'] = this.citizenshipNo;
    data['son_no'] = this.sonNo;
    data['daughter_no'] = this.daughterNo;
    data['is_death'] = this.isDeath;
    data['tax_payer_id'] = this.taxPayerId;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['is_minor'] = this.isMinor;
    data['applied_by'] = this.appliedBy;
    data['death_date_bs'] = this.deathDateBs;
    data['death_date_ad'] = this.deathDateAd;
    data['full_name_np'] = this.fullNameNp;
    data['full_name_en'] = this.fullNameEn;
    data['relation'] = this.relation;
    data['relations'] = this.relations;

    return data;
  }
}
