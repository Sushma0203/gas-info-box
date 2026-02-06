import 'dart:io';

import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:gas_flutter/core/app_template/utils/app_toast.dart';
import 'package:html/parser.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

String? getImageUrlFromHtmlHref(String url) {
  final document = parse(url);
  final hrefs = document
      .getElementsByTagName('a')
      .where((e) => e.attributes.containsKey('href'))
      .map((e) => e.attributes['href'])
      .toString();
  return hrefs.replaceAll("(", "").replaceAll(")", "");
}

class DownloadUtils {
  downloadFile(String url, String filename,
      {Map<String, String>? header}) async {
    // PermissionStatus status = await Permission.manageExternalStorage.request();
    // Permission permission = Permission.storage;

    // if (status.isGranted) {
    // if (Platform.isAndroid) {
    //   final androidInfo = await DeviceInfoPlugin().androidInfo;

    //   double androidVersion = double.tryParse(androidInfo.version.release) ?? 0;

    //   if (androidVersion <= 12) {
    //     permission = Permission.accessMediaLocation;
    //   } else {
    //     permission = Permission.storage;
    //   }
    // }
    final status = await Permission.accessMediaLocation.request();
    if (status.isGranted) {
      try {
        downloadFileFromLink(url, filename, header: header);
      } catch (e) {
        showErrorToast(message: e.toString());
      }
    } else {
      showErrorToast(message: "No Permission");
    }
  }

  downloadFileFromLink(String link, String filename,
      {Map<String, String>? header}) async {
    var externalPath;
    if (Platform.isAndroid) {
      externalPath = await getExternalStorageDirectory();
    } else {
      externalPath = await getApplicationDocumentsDirectory();
    }
    String? downloadLink;

    try {
      downloadLink = await FlutterDownloader.enqueue(
        url: link,
        headers: header ?? {},
        savedDir: externalPath!.path,
        fileName: filename,
        saveInPublicStorage: true,
        openFileFromNotification:
            true, // click on notification to open downloaded file (for Android)
      );
    } catch (e) {
      showErrorToast(message: e.toString());
    }
  }
}
