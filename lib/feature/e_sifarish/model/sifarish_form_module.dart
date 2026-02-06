import 'dart:io';

import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/list_extension.dart';
import 'package:gas_flutter/feature/profile/domain/dao/kyc_model.dart';
import 'package:gas_flutter/feature/profile/presentation/cubit/my_profile_cubit.dart';

class SifarishFormModel {
  bool? status;
  String? message;
  FormData? data;

  SifarishFormModel({this.status, this.message, this.data});

  SifarishFormModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new FormData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class FormData {
  bool? isTaxcodeRequired;
  List<Fields>? fields;
  List<SifarishDocuments>? documents;

  FormData({this.isTaxcodeRequired, this.fields, this.documents});

  FormData.fromJson(Map<String, dynamic> json) {
    isTaxcodeRequired = json['is_taxcode_required'];
    if (json['fields'] != null) {
      fields = <Fields>[];
      json['fields'].forEach((v) {
        fields!.add(new Fields.fromJson(v));
      });
    }
    if (json['documents'] != null) {
      documents = <SifarishDocuments>[];
      json['documents'].forEach((v) {
        documents!.add(new SifarishDocuments.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['is_taxcode_required'] = this.isTaxcodeRequired;
    if (this.fields != null) {
      data['fields'] = this.fields!.map((v) => v.toJson()).toList();
    }
    if (this.documents != null) {
      data['documents'] = this.documents!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Fields {
  String? key;

  String? initialValue;
  String? labelNp;
  String? labelEn;
  String? type;
  bool? dropdown;
  bool? required;
  List<Options>? options;
  String? comment;
  String? format;
  dynamic currentValue;
  dynamic controller;
  // for house land areas
  bool? enabled;

  Fields(
      {this.key,
      this.labelNp,
      this.labelEn,
      this.type,
      this.enabled = true,
      this.initialValue,
      this.controller,
      this.dropdown,
      this.required,
      this.options,
      this.comment,
      this.currentValue,
      this.format});

  Fields.fromJson(Map<String, dynamic> json) {
    KycRequest? model = getIt<MyProfileCubit>().state.kycProfileState.data;
    key = json['key'];
    labelNp = json['label_np'];
    labelEn = json['label_en'];
    type = json['type'];
    initialValue = json['initial_value'] ?? '';
    dropdown = json['dropdown'];
    required = json['required'];
    if (json['options'] != null) {
      options = <Options>[];
      json['options'].forEach((v) {
        options!.add(new Options.fromJson(v));
      });
    }

    if (json['key'] == 'apply_ward_no') {
      currentValue = options?.firstWhereOrNull(
        (element) =>
            element.key.toString() ==
                (getIt<MyProfileCubit>().state.myProfileState.data?.wardNo ??
                    '') ||
            element.key.toString() == model?.clientWard,
      );
    }

    if (json['key'] == 'mother_name_np' || json['key'] == 'mother_name_en') {
      Relatives relative = model?.relatives?.firstWhereOrNull(
          (element) => element.relationNameEn?.toLowerCase() == 'mother');
      if (json['key'] == 'mother_name_en') {
        initialValue = relative.fullnameEn;
        currentValue = relative.fullnameEn;
      } else {
        initialValue = relative.fullnameNp;
        currentValue = relative.fullnameNp;
      }
    } else if (json['key'] == 'father_name_np' ||
        json['key'] == 'father_name_en') {
      Relatives relative = model?.relatives?.firstWhereOrNull(
          (element) => element.relationNameEn?.toLowerCase() == 'father');
      if (json['key'] == 'father_name_en') {
        initialValue = relative.fullnameEn;
        currentValue = relative.fullnameEn;
      } else {
        initialValue = relative.fullnameNp;
        currentValue = relative.fullnameNp;
      }
    } else if (json['key'] == 'grandfather_name_np' ||
        json['key'] == 'grandfather_name_en') {
      Relatives relative = model?.relatives?.firstWhereOrNull(
          (element) => element.relationNameEn?.toLowerCase() == 'grandfather');
      if (json['key'] == 'grandfather_name_en') {
        initialValue = relative.fullnameEn;
        currentValue = relative.fullnameEn;
      } else {
        initialValue = relative.fullnameNp;
        currentValue = relative.fullnameNp;
      }
    } else if (json['key'] == 'citizenship_no') {
      initialValue = model?.citizenshipNumber ?? '';
      currentValue = model?.citizenshipNumber ?? '';
    } else if (json['key'] == 'full_name_np') {
      initialValue = model?.fullnameNp ?? '';
      currentValue = model?.fullnameNp ?? '';
    } else if (json['key'] == 'full_name_en') {
      initialValue = model?.fullnameEn ?? '';
      currentValue = model?.fullnameEn ?? '';
    } else if (json['key'] == 'date_of_birth_bs') {
      initialValue = model?.dobBs ?? '';
      currentValue = model?.dobBs ?? '';
    } else if (json['key'] == 'date_of_birth_ad') {
      initialValue = model?.dobAd ?? '';
      currentValue = model?.dobAd ?? '';
    } else if (json['key'] == 'citizenship_issued_district_id') {
      initialValue = model?.citizenshipIssuedDistrictId ?? '';
      currentValue = model?.citizenshipIssuedDistrictId ?? '';
    } else if (json['key'] == 'citizenship_issued_date_bs') {
      initialValue = model?.citizenshipIssuedDateBs ?? '';
      currentValue = model?.citizenshipIssuedDateBs ?? '';
    } else if (json['key'] == 'citizenship_issued_date_ad') {
      initialValue = model?.citizenshipIssuedDateAd ?? '';
      currentValue = model?.citizenshipIssuedDateAd ?? '';
    } else if (json['key'] == 'phone') {
      initialValue =
          getIt<MyProfileCubit>().state.myProfileState.data?.mobileNo ?? '';
      currentValue =
          getIt<MyProfileCubit>().state.myProfileState.data?.mobileNo ?? '';
    } else if (json['key'] == 'email') {
      initialValue =
          getIt<MyProfileCubit>().state.myProfileState.data?.email ?? '';
      currentValue =
          getIt<MyProfileCubit>().state.myProfileState.data?.email ?? '';
    }

    comment = json['comment'];
    format = json['format'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['key'] = this.key;
    data['label_np'] = this.labelNp;
    data['label_en'] = this.labelEn;
    data['type'] = this.type;
    data['dropdown'] = this.dropdown;
    data['required'] = this.required;
    if (this.options != null) {
      data['options'] = this.options!.map((v) => v.toJson()).toList();
    }
    data['comment'] = this.comment;
    data['format'] = this.format;
    return data;
  }
}

class Options {
  dynamic key;
  dynamic value;

  Options({this.key, this.value});

  Options.fromJson(Map<String, dynamic> json) {
    key = json['key'];
    value = json['value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['key'] = this.key;
    data['value'] = this.value;
    return data;
  }
}

class SifarishDocuments {
  String? key;
  String? labelNp;
  String? labelEn;
  String? type;
  bool? required;
  File? selectedFile;

  String? fiscalYearCode;
  String? receiptNo;
  String? receiptDateBs;

  SifarishDocuments(
      {this.key,
      this.labelNp,
      this.labelEn,
      this.type,
      this.selectedFile,
      this.required,
      this.fiscalYearCode,
      this.receiptNo,
      this.receiptDateBs});

  SifarishDocuments.fromJson(Map<String, dynamic> json) {
    key = json['key'];
    labelNp = json['label_np'];
    labelEn = json['label_en'];
    type = json['type'];
    required = json['required'];
    fiscalYearCode = json['fiscal_year_code'];
    receiptNo = json['receipt_no'];
    receiptDateBs = json['receipt_date_bs'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['key'] = this.key;
    data['label_np'] = this.labelNp;
    data['label_en'] = this.labelEn;
    data['type'] = this.type;
    data['required'] = this.required;
    data['fiscal_year_code'] = this.fiscalYearCode;
    data['receipt_no'] = this.receiptNo;
    data['receipt_date_bs'] = this.receiptDateBs;
    return data;
  }
}
