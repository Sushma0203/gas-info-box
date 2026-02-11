import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:open_filex/open_filex.dart';

class FileViewerScreen extends StatelessWidget {
  final String file;

  const FileViewerScreen({
    super.key,
    required this.file,
  });

  bool get _isImage {
    final f = file.toLowerCase();
    return f.endsWith('.png') ||
        f.endsWith('.jpg') ||
        f.endsWith('.jpeg') ||
        f.endsWith('.webp');
  }

  bool get _isPdf => file.toLowerCase().endsWith('.pdf');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    /// 🖼 IMAGE FILE
    if (_isImage) {
      return Center(
        child: PhotoView(
          imageProvider: NetworkImage(file),
          backgroundDecoration: const BoxDecoration(color: Colors.black),
          minScale: PhotoViewComputedScale.contained,
          maxScale: PhotoViewComputedScale.covered * 3,
        ),
      );
    }

    /// 📄 PDF FILE
    if (_isPdf) {
      return SfPdfViewer.network(file);
    }

    /// 📁 OTHER FILE TYPES
    Future.microtask(() => OpenFilex.open(file));

    return const Center(
      child: Text(
        "Opening file...",
        style: TextStyle(color: Colors.white),
      ),
    );
  }
}
