import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/widget/media/cubit/media_store_cubit.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:video_player/video_player.dart';

class MediaPreviewWidget extends StatefulWidget {
  final MediaModel? mediaModel;
  final VoidCallback onRemove;

  const MediaPreviewWidget({
    super.key,
    required this.mediaModel,
    required this.onRemove,
  });

  @override
  _MediaPreviewWidgetState createState() => _MediaPreviewWidgetState();
}

class _MediaPreviewWidgetState extends State<MediaPreviewWidget> {
  VideoPlayerController? _videoController;

  @override
  void initState() {
    context.read<MediaStoreCubit>().removeMedia();

    super.initState();
    _initializeVideoController();
  }

  @override
  void didUpdateWidget(covariant MediaPreviewWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.mediaModel != widget.mediaModel) {
      _initializeVideoController();
    }
  }

  void _initializeVideoController() {
    _videoController?.dispose();

    if (widget.mediaModel?.attachmentType == AttachmentType.video) {
      _videoController =
          VideoPlayerController.file(File(widget.mediaModel?.filePath ?? ''))
            ..initialize().then((_) {
              setState(() {});
              _videoController?.play();
            });
    }
  }

  @override
  void dispose() {
    _videoController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final media = widget.mediaModel;
    if (media?.filePath == null) return const SizedBox.shrink();

    return Stack(
      children: [
        Container(
          height: 100.h,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(6.r),
              topRight: Radius.circular(6.r),
            ),
            color: AppColors.lightGreyColor.lightModeColor,
          ),
          child: media?.attachmentType == AttachmentType.video
              ? _videoController != null &&
                      _videoController!.value.isInitialized
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: AspectRatio(
                        aspectRatio: _videoController!.value.aspectRatio,
                        child: VideoPlayer(_videoController!),
                      ),
                    )
                  : const Center(
                      child: CircularProgressIndicator(),
                    )
              : ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.file(
                    media?.attachmentType == AttachmentType.image
                        ? File(media?.filePath ?? '')
                        : File(media?.filePath ?? ''),
                    fit: BoxFit.contain,
                  ),
                ),
        ),
        Positioned(
          top: 5,
          right: 5,
          child: CircleAvatar(
            backgroundColor: Colors.black54,
            child: IconButton(
              icon: const Icon(Icons.close, color: Colors.white, size: 18),
              onPressed: widget.onRemove,
            ),
          ),
        ),
      ],
    );
  }
}
