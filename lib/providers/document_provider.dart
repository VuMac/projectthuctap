// lib/providers/document_provider.dart

import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

class DocumentProvider extends ChangeNotifier {
  final List<PlatformFile> _documents = [];

  List<PlatformFile> get documents => _documents;
  // thêm
  void addDocument(PlatformFile file) {
    _documents.add(file);
    notifyListeners();
  }
  //xóa
  void removeDocument(PlatformFile file) {
    _documents.remove(file);
    notifyListeners();
  }
}