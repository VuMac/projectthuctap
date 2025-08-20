// lib/Page/document_list_page.dart

import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:open_filex/open_filex.dart';
import 'package:provider/provider.dart';
import 'package:projectthuctap/providers/document_provider.dart';
import 'package:projectthuctap/Page/pdf_viewer_page.dart';

class DocumentListPage extends StatelessWidget {
  const DocumentListPage({super.key});

  Future<void> _pickPDF(BuildContext context) async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );

    if (result != null) {
      Provider.of<DocumentProvider>(context, listen: false).addDocument(result.files.first);
    }
  }

  void _openFile(String? filePath) {
    if (filePath != null) {
      OpenFilex.open(filePath);
    }
  }

  @override
  Widget build(BuildContext context) {
    final documents = Provider.of<DocumentProvider>(context).documents;

    return Scaffold(
      body: documents.isEmpty ? _buildEmptyState() : _buildDocumentList(context, documents),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _pickPDF(context),
        label: const Text('Tải lên PDF'),
        icon: const Icon(Icons.upload_file),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            'assets/images/Logo-icon@4x.png',
            height: 80,
          ),
          const SizedBox(height: 16),
          const Text(
            'Bạn chưa có tài liệu nào',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'Hãy tải lên một file PDF để bắt đầu',
            style: TextStyle(color: Colors.black54),
          ),
        ],
      ),
    );
  }

  Widget _buildDocumentList(BuildContext context, List<PlatformFile> documents) {
    return ListView.builder(
      itemCount: documents.length,
      itemBuilder: (context, index) {
        final doc = documents[index];
        return ListTile(
          leading: const Icon(Icons.picture_as_pdf, color: Colors.red),
          title: Text(doc.name),
          subtitle: Text('${(doc.size / 1024).toStringAsFixed(2)} KB'),
          onTap: () {
            if (doc.path != null) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PdfViewerPage(pdfPath: doc.path!),
                ),
              );
            }
          },
          // Thêm nút xóa tài liệu
          trailing: IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: () {
              // Sử dụng Provider để gọi hàm xóa
              Provider.of<DocumentProvider>(context, listen: false).removeDocument(doc);
            },
          ),
        );
      },
    );
  }
}