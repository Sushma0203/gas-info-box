import 'dart:io';

import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/profile/presentation/cubit/my_profile_cubit.dart';

class GunasoRequestDto {
  String description;
  String? entityType;
  String? id;
  String title;
  String address;
  File? image;
  int? deparmentId;
  String? mobile;
  String wardNo;
  bool isForUpdate;
  int? selectedGunasoType;
  String? latitude;
  String? longitude;
  bool? isMobHidden;

  GunasoRequestDto({
    required this.description,
    this.image,
    this.entityType,
    this.mobile,
    required this.title,
    this.id,
    required this.address,
    required this.wardNo,
    this.deparmentId,
    this.isForUpdate = false,
    required this.selectedGunasoType,
    required this.latitude,
    required this.longitude,
    this.isMobHidden,
  });

  Map<String, dynamic> toJson() {
    return {
      "is_private": isMobHidden,
      "description": description,
      "entity_type": entityType,
      "file_name": image,
      "title": title,
      "address": address,
      if (entityType == "ward") ...{
        "ward_no": wardNo,
      } else ...{
        "branch_id": deparmentId
      },
      "full_name": getIt<MyProfileCubit>().state.myProfileState.data?.fullname,
      if (mobile != null) "mobile_no": mobile,
      "complaint_type_id": selectedGunasoType,
      "latitude": latitude,
      "longitude": longitude,
    };
  }
}
