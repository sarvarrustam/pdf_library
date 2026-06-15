import 'package:flutter/material.dart';
import '../data/models/pdf_model.dart';
import '../data/repositories/pdf_repository.dart';
import 'package:uuid/uuid.dart';

class PdfViewModel extends ChangeNotifier {
  final PdfRepository _repository = PdfRepository();

  List<PdfModel> pdfs = [];

  List<PdfModel> filteredPdfs = [];

  String searchQuery = '';
  String? selectedCategoryId;

  Future<void> loadPdfs() async {
    pdfs = _repository.getPdfs();
    applyFilters();
  }

  void setCategory(String? categoryId) {
    selectedCategoryId = categoryId;
    applyFilters();
  }

  void search(String query) {
    searchQuery = query;
    applyFilters();
  }

  void applyFilters() {
    List<PdfModel> temp = [...pdfs];

    // 📁 CATEGORY FILTER
    if (selectedCategoryId != null) {
      temp = temp.where((e) => e.categoryId == selectedCategoryId).toList();
    }

    // 🔍 SEARCH FILTER
    if (searchQuery.isNotEmpty) {
      temp = temp.where((e) {
        return e.title.toLowerCase().contains(searchQuery.toLowerCase());
      }).toList();
    }

    filteredPdfs = temp;
    notifyListeners();
  }

  Future<void> importPdf({required String categoryId}) async {
    final path = await _repository.pickAndSavePdf(); // agar service bor

    if (path == null) return;

    final pdf = PdfModel(
      id: const Uuid().v4(),
      title: path.split('/').last,
      path: path,
      categoryId: categoryId,
      createdAt: DateTime.now(),
    );

    await _repository.addPdf(pdf);
    await loadPdfs();
  }
}
