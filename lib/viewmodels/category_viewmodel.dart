import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import '../data/models/category_model.dart';
import '../data/repositories/category_repository.dart';

class CategoryViewModel extends ChangeNotifier {
  final CategoryRepository _repository = CategoryRepository();

  List<CategoryModel> categories = [];

  Future<void> loadCategories() async {
    categories = _repository.getCategories();
    notifyListeners();
  }

  Future<void> addCategory(String name) async {
    final category = CategoryModel(id: const Uuid().v4(), name: name);

    await _repository.addCategory(category);

    await loadCategories();
  }

  Future<void> deleteCategory(String id) async {
    await _repository.deleteCategory(id);

    await loadCategories();
  }
}
