import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/permission_service/custom_permission_mx.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';

enum ImageType { gallery, camera }

void showLoadingDialog(
    {required bool display, required BuildContext context, String? title}) {
  if (display) {
    showDialog(
      barrierDismissible: false,
      barrierColor:
          getColorByTheme(context: context, colorClass: AppColors.primaryColor)
              .withValues(alpha: 0.7),
      context: getIt<NavigationService>().getNavigationContext(),
      builder: (appContext) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4.w),
          ),
          elevation: 0,
          backgroundColor: Colors.transparent,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              TextWidget('Please wait'),
              10.verticalSpace,
              Center(
                child: CircularProgressIndicator.adaptive(),
              ),
            ],
          ),
        );
      },
    );
  } else {
    getIt<NavigationService>().pop();
  }
}

mixin ImagePickerServices on CustomPermissionHandlerMx {
  Future<void> showImageSelectOptionBottomSheet({
    required BuildContext context,
    required void Function(File? file) onSuccess,
    bool isToCropImage = false,
    bool isForOMR = false,
    bool isToEnableEdgeDetection = false,
    String? title,
    bool isToCompressImage = true,
  }) async {
    if (isForOMR) {
      permissionChecker(
        context: context,
        permissionFor: PermissionFor.camera,
      );
    } else {
      await showModalBottomSheet(
        context: context,
        backgroundColor: Colors.transparent,
        elevation: 0.0,
        builder: (_) {
          return Container(
            height: 195.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16.r),
                topRight: Radius.circular(16.r),
              ),
              color: Theme.of(context).brightness == Brightness.light
                  ? getColorByTheme(
                      context: context, colorClass: AppColors.whiteColor)
                  : Theme.of(context).scaffoldBackgroundColor,
              boxShadow: [
                BoxShadow(
                  offset: const Offset(4, 0),
                  blurRadius: 16.0.w,
                  spreadRadius: 0.0,
                  color: const Color.fromRGBO(0, 0, 0, 0.08),
                ),
              ],
            ),
            child: IntrinsicHeight(
              child: Column(
                children: [
                  20.verticalSpace,
                  if (title != null && title.trim().isNotEmpty) ...{
                    Container(
                      height: 4.h,
                      width: 80.w,
                      decoration: BoxDecoration(
                        color: Theme.of(context).dividerColor,
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    ),
                    20.verticalSpace,
                    TextWidget(
                      title,
                    ),
                    20.verticalSpace,
                  },
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    // mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildBottomSheetOptionWidget(
                        context: context,
                        type: ImageType.camera,
                        isToCropImage: isToCropImage,
                        onSuccess: onSuccess,
                        isToCompressImage: isToCompressImage,
                      ),
                      _buildBottomSheetOptionWidget(
                        context: context,
                        type: ImageType.gallery,
                        isToCropImage: isToCropImage,
                        onSuccess: onSuccess,
                        isToCompressImage: isToCompressImage,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      );
    }
  }

  Widget _buildBottomSheetOptionWidget({
    required BuildContext context,
    required ImageType type,
    required void Function(File? file) onSuccess,
    required bool isToCropImage,
    required bool isToCompressImage,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        InkWell(
          splashColor: getColorByTheme(
                  context: context, colorClass: AppColors.primaryColor)
              .withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(20.0.w),
          onTap: () async {
            File? file = await handleOnTap(
              context: context,
              imageType: type,
              isToCropImage: isToCropImage,
              isToCompressImage: isToCompressImage,
            );
            if (file != null) onSuccess(file);
            // }
          },
          child: Container(
            height: 73.h,
            width: 73.h,
            decoration: BoxDecoration(
              color: getColorByTheme(
                      context: context, colorClass: AppColors.primaryColor)
                  .withValues(alpha: 0.25),
              shape: BoxShape.circle,
            ),
            padding: EdgeInsets.all(25.w),
            child: type == ImageType.camera
                ? Icon(
                    Icons.camera,
                  )
                : Icon(
                    Icons.photo,
                  ),
          ),
        ),
        SizedBox(height: 10.h),
        TextWidget(
          type == ImageType.camera ? 'Camera' : 'Gallery',
        )
      ],
    );
  }

  Future<File?> handleOnTap({
    required BuildContext context,
    required ImageType imageType,
    required bool isToCropImage,
    required bool isToCompressImage,
  }) async {
    File? result;
    File? images;
    if (imageType == ImageType.gallery) {
      await permissionChecker(
        context: context,
        permissionFor: PermissionFor.gallery,
        getFiles: (files) => images = files,
        maxImage: 1,
      );
    } else {
      await permissionChecker(
        context: context,
        permissionFor: PermissionFor.camera,
        getFiles: (files) => images = files,
        maxImage: 1,
      );
    }

    if (images != null) {
      result = images!;
    }
    return result;
  }

  /// bottom sheet with camera and gallery option to select multiple images
  Future<void> pickImageOptionFromBottomSheet({
    required BuildContext context,
    required void Function(File? files) onSuccess,
    bool isToEnableEdgeDetection = false,
    String? title,
    bool isToCompressImage = true,
    int sizeInMb = 1,
    bool isToCropImage = false,
  }) async {
    await showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      elevation: 0.0,
      builder: (context) {
        return Container(
          height: 190.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16.r),
              topRight: Radius.circular(16.r),
            ),
            color: Theme.of(context).brightness == Brightness.light
                ? getColorByTheme(
                    context: context, colorClass: AppColors.whiteColor)
                : Theme.of(context).scaffoldBackgroundColor,
            boxShadow: [
              BoxShadow(
                offset: const Offset(4, 0),
                blurRadius: 16.0.w,
                spreadRadius: 0.0,
                color: const Color.fromRGBO(0, 0, 0, 0.08),
              ),
            ],
          ),
          child: IntrinsicHeight(
            child: Column(
              children: [
                20.verticalSpace,
                if (title != null && title.trim().isNotEmpty) ...{
                  Container(
                    height: 4.h,
                    width: 80.w,
                    decoration: BoxDecoration(
                      color: Theme.of(context).dividerColor,
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                  ),
                  20.verticalSpace,
                  TextWidget(
                    title,
                  ),
                  20.verticalSpace,
                },
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  // mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildPickImageOptionWidget(
                      context: context,
                      type: ImageType.camera,
                      onSuccess: onSuccess,
                      isToCompressImage: isToCompressImage,
                      sizeInMb: sizeInMb,
                      isToCropImage: isToCropImage,
                    ),
                    _buildPickImageOptionWidget(
                      context: context,
                      type: ImageType.gallery,
                      onSuccess: onSuccess,
                      isToCompressImage: isToCompressImage,
                      sizeInMb: sizeInMb,
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildPickImageOptionWidget({
    required BuildContext context,
    required ImageType type,
    required void Function(File? files) onSuccess,
    required bool isToCompressImage,
    int sizeInMb = 5,
    bool isToCropImage = false,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        InkWell(
          splashColor: getColorByTheme(
                  context: context, colorClass: AppColors.primaryColor)
              .withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(20.w),
          onTap: () async {
            getIt<NavigationService>().pop();

            showLoadingDialog(display: true, context: context);
            File? files;
            // if (isToCropImage) {
            //   File? file = await handleOnTap(
            //     context: context,
            //     imageType: type,
            //     isToCropImage: isToCropImage,
            //     isToCompressImage: isToCompressImage,
            //   );
            //   if (file != null) {
            //     files.add(file);
            //   }
            // } else {
            files = await _handleMultiImageOnTap(
              context: context,
              imageType: type,
            );
            // }
            if (files != null) {
              onSuccess(files);
            }
            showLoadingDialog(display: false, context: context);

            // getIt<NavigationService>().goBack();
          },
          child: Container(
            height: 73.h,
            width: 73.h,
            decoration: BoxDecoration(
              color: getColorByTheme(
                      context: context, colorClass: AppColors.primaryColor)
                  .withValues(alpha: 0.25),
              shape: BoxShape.circle,
            ),
            padding: EdgeInsets.all(25.w),
            child: type == ImageType.camera
                ? Icon(
                    Icons.camera,
                  )
                : Icon(
                    Icons.photo,
                  ),
          ),
        ),
        SizedBox(height: 10.h),
        TextWidget(
          type == ImageType.camera ? "Camera" : "Gallery",
        )
      ],
    );
  }

  Future<File?> _handleMultiImageOnTap({
    required BuildContext context,
    required ImageType imageType,
  }) async {
    File? images;
    if (imageType == ImageType.gallery) {
      await permissionChecker(
        context: context,
        permissionFor: PermissionFor.gallery,
        getFiles: (files) => images = files,
        maxImage: 1,
      );
    } else {
      await permissionChecker(
        context: context,
        permissionFor: PermissionFor.camera,
        getFiles: (files) => images = files,
        maxImage: 1,
      );
    }
    return Future.value(images);
  }
}
