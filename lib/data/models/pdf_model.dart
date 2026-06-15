import 'package:hive/hive.dart';

part 'pdf_model.g.dart';

@HiveType(typeId: 1)
class PdfModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String path;

  @HiveField(3)
  final String categoryId;

  @HiveField(4)
  final DateTime createdAt;

  PdfModel({
    required this.id,
    required this.title,
    required this.path,
    required this.categoryId,
    required this.createdAt,
  });
}
