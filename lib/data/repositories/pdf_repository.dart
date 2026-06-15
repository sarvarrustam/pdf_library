import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf_library/data/models/pdf_model.dart';

class PdfRepository {
  Future<String?> pickAndSavePdf() async {
    final result = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );

    if (result == null || result.files.single.path == null) {
      return null;
    }

    final file = File(result.files.single.path!);

    final dir = await getApplicationDocumentsDirectory();
    final pdfDir = Directory('${dir.path}/pdfs');

    if (!await pdfDir.exists()) {
      await pdfDir.create(recursive: true);
    }

    final fileName = result.files.single.name;

    final savedFile = await file.copy('${pdfDir.path}/$fileName');

    return savedFile.path;
  }

  Future<void> addPdf(PdfModel pdf) async {
    final box = Hive.box<PdfModel>('pdfs');
    await box.put(pdf.id, pdf);
  }

  List<PdfModel> getPdfs() {
    final box = Hive.box<PdfModel>('pdfs');
    return box.values.toList();
  }
}
