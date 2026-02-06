import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';

class AttachmentModel {
  final AttachmentType attachmentType;
  final int id;
  final String path;
  final String? title;
  final Function()? onDownloadFile;

  AttachmentModel({
    required this.attachmentType,
    required this.id,
    required this.path,
    this.title,
    this.onDownloadFile,
  });
}

class ImagePreviewScreen extends StatefulWidget {
  final List<AttachmentModel> attachmentList;
  const ImagePreviewScreen({super.key, required this.attachmentList});

  @override
  State<ImagePreviewScreen> createState() => _ImagePreviewScreenState();
}

class _ImagePreviewScreenState extends State<ImagePreviewScreen> {
  final ValueNotifier<bool> _isLoading = ValueNotifier(false);

  final PageController _controller = PageController();
  List<String> images = <String>[];

  @override
  void initState() {
    images = widget.attachmentList.map((AttachmentModel e) => e.path).toList();
    super.initState();
  }

  Widget _imageGalleryLoadingBuilder(ImageChunkEvent? event) => Center(
        child: SizedBox(
          width: 20,
          height: 20,
          child: CircularProgressIndicator(
            value: event == null || event.expectedTotalBytes == null
                ? 0
                : event.cumulativeBytesLoaded / event.expectedTotalBytes!,
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvoked: (bool didPop) {
        if (didPop) {}
      },
      child: Scaffold(
        floatingActionButton:
            widget.attachmentList.firstOrNull?.onDownloadFile != null
                ? Container(
                    width: 1.sw,
                    height: 0.06.sh,
                    decoration: BoxDecoration(
                      color: getColorByTheme(
                          context: context, colorClass: AppColors.primaryColor),
                      borderRadius: BorderRadius.circular(5.r),
                    ),
                    child: TextWidget('Download', color: AppColors.whiteColor),
                  )
                    .center()
                    .padHorizontal(horizontal: 6.w)
                    .padBottom(bottom: 4.h)
                    .padLeft(left: 20.w)
                    .onTap(() {
                    int currentIndex =
                        _controller.page!.round(); // Get the current page index

                    final attachment = widget.attachmentList[currentIndex];

                    if (attachment.onDownloadFile != null) {
                      _isLoading.value = true;
                      attachment.onDownloadFile!();
                    }
                  })
                : SizedBox.shrink(),
        body: Stack(
          children: <Widget>[
            PhotoViewGallery.builder(
              builder: (BuildContext context, int index) =>
                  PhotoViewGalleryPageOptions(
                imageProvider: CachedNetworkImageProvider(
                  images[index],
                ),
                initialScale: PhotoViewComputedScale.contained * 0.95,
                minScale: PhotoViewComputedScale.contained * 0.95,
                maxScale: PhotoViewComputedScale.covered * 2,
                heroAttributes: PhotoViewHeroAttributes(tag: index),

                // Optional
              ),
              itemCount: images.length,
              loadingBuilder: (BuildContext context, ImageChunkEvent? event) =>
                  _imageGalleryLoadingBuilder(event),
              pageController: _controller,
              scrollPhysics: const ClampingScrollPhysics(),
            ),
            Positioned.directional(
              end: 16,
              textDirection: Directionality.of(context),
              top: 56,
              child: CloseButton(
                color: getColorByTheme(
                    context: context, colorClass: AppColors.whiteColor),
                onPressed: () {
                  getIt<NavigationService>().pop();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
