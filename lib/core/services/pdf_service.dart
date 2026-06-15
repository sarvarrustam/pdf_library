import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';

class PdfService {
  Future<String?> pickAndSavePdf() async {
    final result = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );

    if (result == null) return null;

    final file = File(result.files.single.path!);

    final appDir = await getApplicationDocumentsDirectory();

    final pdfFolder = Directory('${appDir.path}/pdfs');

    if (!await pdfFolder.exists()) {
      await pdfFolder.create(recursive: true);
    }

    final fileName = result.files.single.name;

    final savedFile = await file.copy('${pdfFolder.path}/$fileName');

    return savedFile.path;
  }
}
