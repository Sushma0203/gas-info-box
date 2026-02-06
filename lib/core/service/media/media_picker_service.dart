import 'dart:io';

import 'package:image_picker/image_picker.dart';

class MediaPickerService {
  final ImagePicker _picker = ImagePicker();

  Future<File?> pickMedia(
      {bool isVideo = false, ImageSource source = ImageSource.gallery}) async {
    final pickedFile =
        //  isVideo
        //     ?
        await _picker.pickImage(
            source: source, imageQuality: 50, maxWidth: 800, maxHeight: 800);
    // : await _picker.pickImage(source: source);

    if (pickedFile != null) {
      return File(pickedFile.path);
    }
    return null;
  }
}
