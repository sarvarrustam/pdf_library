import 'package:hive_flutter/hive_flutter.dart';

import '../../data/models/category_model.dart';
import '../../data/models/pdf_model.dart';

class HiveService {
  static Future<void> init() async {
    await Hive.initFlutter();

    Hive.registerAdapter(CategoryModelAdapter());
    Hive.registerAdapter(PdfModelAdapter());

    await Hive.openBox<CategoryModel>('categories');
    await Hive.openBox<PdfModel>('pdfs');
  }
}
