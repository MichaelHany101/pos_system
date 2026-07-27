import 'package:flutter/foundation.dart';

import '../models/cart_item.dart';
import '../models/product.dart';
import '../services/app_database.dart';
import 'product_controller.dart';
import 'sales_controller.dart';

class CartController extends ChangeNotifier {
  CartController(this._database);

  final AppDatabase _database;
  final List<CartItem> _items = [];
  bool _isCheckingOut = false;

  List<CartItem> get items => List.unmodifiable(_items);
  bool get isCheckingOut => _isCheckingOut;
  bool get isEmpty => _items.isEmpty;
  int get itemCount => _items.fold(0, (total, item) => total + item.quantity);
  double get subtotal =>
      _items.fold(0, (total, item) => total + item.lineTotal);
  double get cost => _items.fold(
    0,
    (total, item) => total + item.product.cost * item.quantity,
  );
  double get profit => subtotal - cost;
  double get tax => subtotal * 0.14;
  double get total => subtotal + tax;

  void addProduct(Product product) {
    if (product.id == null || product.stock <= 0) return;

    final index = _items.indexWhere((item) => item.product.id == product.id);
    if (index == -1) {
      _items.add(CartItem(product: product, quantity: 1));
    } else {
      final current = _items[index];
      if (current.quantity >= product.stock) return;
      _items[index] = current.copyWith(quantity: current.quantity + 1);
    }
    notifyListeners();
  }

  void decrease(Product product) {
    final index = _items.indexWhere((item) => item.product.id == product.id);
    if (index == -1) return;

    final current = _items[index];
    if (current.quantity <= 1) {
      _items.removeAt(index);
    } else {
      _items[index] = current.copyWith(quantity: current.quantity - 1);
    }
    notifyListeners();
  }

  void remove(Product product) {
    _items.removeWhere((item) => item.product.id == product.id);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }

  Future<int?> checkout({
    required String paymentMethod,
    required ProductController productController,
    required SalesController salesController,
  }) async {
    if (_items.isEmpty || _isCheckingOut) return null;

    _isCheckingOut = true;
    notifyListeners();

    try {
      final saleId = await _database.saveSale(
        cartItems: _items,
        subtotal: subtotal,
        tax: tax,
        total: total,
        profit: profit,
        paymentMethod: paymentMethod,
      );
      _items.clear();
      await productController.loadProducts();
      await salesController.loadSales();
      return saleId;
    } finally {
      _isCheckingOut = false;
      notifyListeners();
    }
  }
}
