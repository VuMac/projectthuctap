// lib/Page/pdf_viewer_page.dart

import 'package:flutter/material.dart';
import 'package:pdfx/pdfx.dart';

class PdfViewerPage extends StatefulWidget {
  final String pdfPath;
  const PdfViewerPage({super.key, required this.pdfPath});

  @override
  State<PdfViewerPage> createState() => _PdfViewerPageState();
}

class _PdfViewerPageState extends State<PdfViewerPage> {
  late PdfControllerPinch _pdfControllerPinch;

  @override
  void initState() {
    super.initState();
    _pdfControllerPinch = PdfControllerPinch(
      document: PdfDocument.openFile(widget.pdfPath),
    );
  }

  @override
  void dispose() {
    _pdfControllerPinch.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Xem Tài liệu'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_document),
            onPressed: () {
              // TODO: Logic để ký số
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Chức năng ký số đang được phát triển')),
              );
            },
            tooltip: 'Ký số',
          ),
        ],
      ),
      body: PdfViewPinch(controller: _pdfControllerPinch),
    );
  }
}