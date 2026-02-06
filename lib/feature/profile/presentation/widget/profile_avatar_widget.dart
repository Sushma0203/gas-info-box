import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/widget/media/cubit/media_store_cubit.dart';
import 'package:gas_flutter/core/app_template/widget/media/image_picker_cam_gallery_widget.dart';
import 'package:gas_flutter/core/app_template/widget/svg_image_renderer_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';

class ProfileAvatarWidget extends StatefulWidget {
  const ProfileAvatarWidget({super.key});

  @override
  State<ProfileAvatarWidget> createState() => _ProfileAvatarWidgetState();
}

class _ProfileAvatarWidgetState extends State<ProfileAvatarWidget> {
  @override
  void initState() {
    context.read<MediaStoreCubit>().removeMedia();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        BlocBuilder<MediaStoreCubit, MediaModel?>(builder: (context, state) {
          return state != null
              ? ClipRRect(
                  borderRadius: BorderRadius.circular(100.r),
                  child: Container(
                    color: AppColors.blueColor.lightModeColor.withAlpha(20),
                    child: Image.file(
                      File(
                        state.filePath ?? '',
                      ),
                      width: 80.w,
                      height: 80.h,
                    ),
                  ),
                )
              : Container(
                  padding: EdgeInsets.all(25.r),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(200.r),
                    color: AppColors.whiteColor.lightModeColor,
                  ),
                  child: SvgImageRenderWidget(
                    svgImagePath: AssetSource.defaultAssetsSource.cameraSvg,
                    width: 52.w,
                    height: 52.h,
                  ),
                );
        }),
        Positioned(
          bottom: 0,
          right: 0,
          child: CircleAvatar(
            radius: 11.r,
            backgroundColor: getColorByTheme(
              context: context,
              colorClass: AppColors.primaryColor,
            ),
            child: SvgImageRenderWidget(
              svgImagePath: AssetSource.defaultAssetsSource.editSvg,
              svgColor: AppColors.whiteColor,
            ).center(),
          ),
        ),
      ],
    ).onTap(() {
      showModalBottomSheet(
        context: context,
        builder: (context) {
          return ImagePickerCamGalleryWidget();
        },
      );
    });
  }
}
