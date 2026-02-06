import 'dart:io';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:path_provider/path_provider.dart';

class FileService {
  static const double maxFileSizeMB = 1.5;

  /// Validates if the file is under max size (in MB).
  static bool validateFileSize(File file) {
    final sizeInBytes = file.lengthSync();
    final sizeInMB = sizeInBytes / (1024 * 1024);
    return sizeInMB <= maxFileSizeMB;
  }

  /// Compress image if it exceeds max size, else return original
  static Future<File> compressIfNeeded(File file) async {
    if (validateFileSize(file)) return file;

    final dir = await getTemporaryDirectory();
    final targetPath =
        '${dir.path}/compressed_${DateTime.now().millisecondsSinceEpoch}.jpg';

    final compressed = await FlutterImageCompress.compressAndGetFile(
      file.absolute.path,
      targetPath,
      quality: 70, // adjust compression quality
      minWidth: 1080,
      minHeight: 1080,
    );

    if (compressed == null) {
      return file; // fallback
    }

    return File(compressed.path);
  }

  /// Ensures file is valid & returns compressed if needed.
  static Future<File?> handleFile(File file) async {
    final compressed = await compressIfNeeded(file);

    if (!validateFileSize(compressed)) {
      // still too large after compression
      return null;
    }
    return compressed;
  }
}
