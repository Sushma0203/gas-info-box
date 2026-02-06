import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:gas_flutter/core/cutom_media/custom_camera_screen.dart';
import 'package:gas_flutter/core/cutom_media/custom_image_picker.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:photo_manager/photo_manager.dart';

enum PermissionFor {
  camera,
  gallery,
  storage,
}

class PermissionHandler {
  Future<PermissionStatus> checkPermission(
      {required PermissionFor permissionFor, bool callLog = true}) async {
    Permission permission = Permission.storage;

    if (permissionFor == PermissionFor.camera) {
      permission = Permission.camera;
    } else if (permissionFor == PermissionFor.gallery) {
      if (Platform.isAndroid) {
        final androidInfo = await DeviceInfoPlugin().androidInfo;

        double androidVersion =
            double.tryParse(androidInfo.version.release) ?? 0;

        if (androidVersion <= 12) {
          permission = Permission.accessMediaLocation;
        } else {
          permission = Permission.photos;
        }
      } else {
        permission = Permission.photos;
      }
    } else if (permissionFor == PermissionFor.storage) {
      if (Platform.isAndroid) {
        final androidInfo = await DeviceInfoPlugin().androidInfo;

        double androidVersion =
            double.tryParse(androidInfo.version.release) ?? 0;

        if (androidVersion <= 12) {
          permission = Permission.accessMediaLocation;
        } else {
          permission = Permission.photos;
        }
      }
    }
    PermissionStatus permissionStatus = await permission.request();

    return permissionStatus;
  }
}

mixin CustomPermissionHandlerMx {
  Future<void> permissionChecker({
    required PermissionFor permissionFor,
    required BuildContext context,
    Function(File?)? getFiles,
    int maxImage = 1,
  }) async {
    switch (permissionFor) {
      case PermissionFor.camera:
        PermissionStatus status = await PermissionHandler()
            .checkPermission(permissionFor: permissionFor);

        if (status == PermissionStatus.granted) {
          File? file = await Navigator.of(context).push<File?>(
            MaterialPageRoute(
              builder: (context) => const CustomCameraScreen(),
            ),
          );

          if (file != null) {
            List<File> files = [];

            files.add(file);
          }
        }
        break;
      case PermissionFor.gallery:
        PermissionStatus status = await PermissionHandler()
            .checkPermission(permissionFor: permissionFor);

        if (status == PermissionStatus.granted) {
          List<AssetEntity>? selectedMedia =
              await Navigator.of(context).push<List<AssetEntity>?>(
            MaterialPageRoute(
              builder: (context) => CustomImagePicker(
                viewModel: CustomImagePickerViewModel(
                  type: RequestType.image,
                  maxImage: maxImage,
                ),
              ),
            ),
          );

          if (selectedMedia != null) {
            for (var element in selectedMedia) {
              File? file = await element.file;
              if (file != null) {
                if (getFiles != null) {
                  getFiles(file);
                }
              }
            }
          }
        }
        break;

      case PermissionFor.storage:
        PermissionStatus status = await PermissionHandler()
            .checkPermission(permissionFor: permissionFor);
        if (status == PermissionStatus.granted) {}
        break;
    }
  }
}
