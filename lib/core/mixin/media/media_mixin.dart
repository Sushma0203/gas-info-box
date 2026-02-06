import 'dart:io';
import 'package:flutter/material.dart';
import 'package:gas_flutter/core/service/media/media_picker_service.dart';

mixin MediaMixin {
  final ValueNotifier<File?> selectedMedia = ValueNotifier<File?>(null);
  final ValueNotifier<bool> isVideo = ValueNotifier<bool>(false);
  final MediaPickerService _mediaPickerService = MediaPickerService();

  Future<void> pickMedia({required bool isVideoSelection}) async {
    final media =
        await _mediaPickerService.pickMedia(isVideo: isVideoSelection);
    if (media != null) {
      selectedMedia.value = media;
      isVideo.value = isVideoSelection;
    }
  }

  void clearMedia() {
    selectedMedia.value = null;
    isVideo.value = false;
  }
}
