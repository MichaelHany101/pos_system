import 'package:flutter/foundation.dart';

import '../models/return_record.dart';
import '../models/sale.dart';
import '../models/sale_item.dart';
import '../services/app_database.dart';
import 'product_controller.dart';
import 'sales_controller.dart';

class ReturnsController extends ChangeNotifier {
  ReturnsController(this._database);

  final AppDatabase _database;

  List<ReturnRecord> _returns = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<ReturnRecord> get returns => List.unmodifiable(_returns);
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  /// Sum of all refund amounts. Subtract this from gross sales revenue
  /// to get the net revenue figure shown on the home screen metric tiles.
  double get totalRefunded =>
      _returns.fold(0, (sum, r) => sum + r.refundAmount);

  Future<void> loadReturns() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _returns = await _database.fetchReturns();
    } catch (_) {
      _errorMessage = 'Could not load returns.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> createReturn({
    required Sale sale,
    required SaleItem item,
    required int quantity,
    required String reason,
    required ProductController productController,
    required SalesController salesController,
  }) async {
    await _database.createReturn(
      sale: sale,
      item: item,
      quantity: quantity,
      reason: reason,
    );
    await loadReturns();
    await productController.loadProducts();
    await salesController.loadSales();
  }
}
