// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/widget/shimmer/default_list_shimmer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/shimmer/shimmer_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

// import 'package:pdf_render/pdf_render.dart' as doc;
// import 'package:pdf_render/pdf_render_widgets.dart';

class PdfArgumentModel {
  final String? title;
  final String? doc;
  final bool showDownlaod;
  PdfArgumentModel({
    this.title,
    this.doc,
    this.showDownlaod = false,
  });
}

class CustomPdfViewer extends StatefulWidget {
  final PdfArgumentModel model;
  const CustomPdfViewer({super.key, required this.model});

  @override
  State<CustomPdfViewer> createState() => _CustomPdfViewerState();
}

class _CustomPdfViewerState extends State<CustomPdfViewer> {
  // late doc.PdfDocument _document;

  bool _isLoading = true;

  @override
  void initState() {
    _loadDocument();
    super.initState();
  }

  @override
  void dispose() {
    // _document.dispose();
    super.dispose();
  }

  Future<void> _loadDocument() async {
    final response = await http.get(Uri.parse(widget.model.doc!));
    final bytes = response.bodyBytes;

    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/document.pdf');
    await file.writeAsBytes(bytes);

    // _document = await doc.PdfDocument.openFile(file.path);
    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppbarWidget(
          showBackButton: true,
          title: widget.model.title ?? "PDF View",
          action: [
            // if (widget.model.showDownlaod) ...{
            //   GestureDetector(
            //     onTap: () {
            //       downloadFile(
            //           // widget.model.doc!
            //           "https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf",
            //           // widget.model.doc?.split('/').lastOrNull
            //           "dummy.pdf" ?? 'test.jpg');
            //     },
            //     child: Padding(
            //       padding: EdgeInsets.only(
            //         right: 10.w,
            //       ),
            //       child: Image.asset(
            //         AppAssets.download,
            //         color: AppColors.primaryColor,
            //         height: 24.h,
            //         width: 24.w,
            //       ),
            //     ),
            //   )
            // }
          ],
        ),
        body: _isLoading
            ? DefaultListShimmerWidget(
                itemCount: 5,
              )
            : SizedBox()
        //  PdfViewer(
        //     doc: _document,
        //   ),
        );
  }
}
