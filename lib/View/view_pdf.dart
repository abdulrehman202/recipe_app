import 'dart:ffi';
import 'dart:typed_data';

import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:recipe_app/View/all_libs.dart';

class PdfViewerScreen extends StatelessWidget {
  final Uint8List fileData;
  const PdfViewerScreen({super.key, required this.fileData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('PDF Document'),actions: [
        IconButton(onPressed: (){}, icon: const Icon(Icons.share))
      ],),
      body: PDFView(
        pdfData: fileData,
        enableSwipe: true,
        swipeHorizontal: false,
        autoSpacing: false,
        pageFling: true,
        onRender: (pages) {
          debugPrint('PDF rendered with $pages pages');
        },
        onError: (error) {
          debugPrint('PDFView Error: $error');
        },
        onPageError: (page, error) {
          debugPrint('PDFView Page $page Error: $error');
        },
      ),
    );
  }
}
