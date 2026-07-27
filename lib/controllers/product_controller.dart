import 'package:flutter/foundation.dart' hide Category;

import '../models/category.dart';
import '../models/product.dart';
import '../services/app_database.dart';

class ProductController extends ChangeNotifier {
  ProductController(this._database);

  final AppDatabase _database;

  List<Product> _products = [];
  List<Category> _categories = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Product> get products => List.unmodifiable(_products);
  List<Category> get categories => List.unmodifiable(_categories);
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> loadProducts() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _products = await _database.fetchProducts();
      _categories = await _database.fetchCategories();
    } catch (error) {
      _errorMessage = 'Could not load products.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addProduct(Product product) async {
    await _database.insertProduct(product);
    await loadProducts();
  }

  Future<void> saveProduct(Product product) async {
    if (product.id == null) {
      await _database.insertProduct(product);
    } else {
      await _database.updateProduct(product);
    }
    await loadProducts();
  }

  Future<void> deleteProduct(int productId) async {
    await _database.deleteProduct(productId);
    await loadProducts();
  }

  Future<void> saveCategory(Category category, {String? oldName}) async {
    if (category.id == null) {
      await _database.insertCategory(category);
    } else {
      await _database.updateCategory(category, oldName ?? category.name);
    }
    await loadProducts();
  }

  Future<void> deleteCategory(Category category) async {
    await _database.deleteCategory(category);
    await loadProducts();
  }
}
