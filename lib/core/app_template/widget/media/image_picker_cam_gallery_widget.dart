import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/widget/media/camera_preview_screen.dart';
import 'package:gas_flutter/core/app_template/widget/svg_image_renderer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/service/media/media_picker_service.dart';
import 'package:image_picker/image_picker.dart';

class ImagePickerCamGalleryWidget extends StatefulWidget {
  final bool isVideo;

  const ImagePickerCamGalleryWidget({
    super.key,
    this.isVideo = false,
  });

  @override
  State<ImagePickerCamGalleryWidget> createState() =>
      _ImagePickerCamGalleryWidgetState();
}

class _ImagePickerCamGalleryWidgetState
    extends State<ImagePickerCamGalleryWidget> {
  final MediaPickerService mediaPickerService = MediaPickerService();
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      height: 160,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildOption(
                context,
                AssetSource.defaultAssetsSource.cameraSvg,
                "Camera",
                ImageSource.camera,
              ),
              _buildOption(
                context,
                AssetSource.defaultAssetsSource.gallerySvg,
                "Gallery",
                ImageSource.gallery,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOption(
      BuildContext context, String asset, String title, ImageSource source) {
    return CircleAvatar(
        backgroundColor: AppColors.primaryColor.lightModeColor.withAlpha(10),
        radius: 55.r,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgImageRenderWidget(
              svgImagePath: asset,
              height: 30.h,
              width: 30.w,
            ),
            10.verticalSpace,
            TextWidget(title),
          ],
        ).onTap(() async {
          if (asset == AssetSource.defaultAssetsSource.cameraSvg) {
            // Check if camera is available
            final cameras = await availableCameras();
            if (cameras.isEmpty) return;
            // Push the camera capture screen

            // push your camera screen, await a File back
            Navigator.push<File?>(
              // ignore: use_build_context_synchronously
              context,
              MaterialPageRoute(
                builder: (_) => CameraCaptureScreen(
                  camera: cameras.first,
                  isToshowVideo: widget.isVideo,
                ),
              ),
            );
          } else {
            // File? file = await mediaPickerService(
            //   isVideo: widget.isVideo,
            //   source: source,
            // );
            // getIt<NavigationService>().pop(file);

            final result = await ImagePicker().pickMedia();
            if (result == null) return;
            final String path = result.path;
            final bool isVideo =
                result.mimeType?.toLowerCase().contains('mp4') ?? false;
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => PreviewScreen(
                  filePath: path,
                  isVideo: isVideo,
                ),
              ),
            );
          }
        }));
  }
}

Future<File?> showMediaPicker(BuildContext context,
    {bool isVideo = false}) async {
  return await showModalBottomSheet<File?>(
    context: context,
    builder: (BuildContext context) {
      return ImagePickerCamGalleryWidget(
        isVideo: isVideo,
      );
    },
  );
}
