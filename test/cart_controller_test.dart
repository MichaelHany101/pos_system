import 'package:flutter_test/flutter_test.dart';
import 'package:pos_system/controllers/cart_controller.dart';
import 'package:pos_system/models/product.dart';
import 'package:pos_system/services/app_database.dart';

void main() {
  test('cart totals include subtotal and tax', () {
    final cart = CartController(AppDatabase.instance);
    const product = Product(
      id: 1,
      name: 'Latte',
      barcode: 'COF-LAT',
      cost: 1.75,
      price: 4.25,
      stock: 5,
      category: 'Coffee',
    );

    cart
      ..addProduct(product)
      ..addProduct(product);

    expect(cart.itemCount, 2);
    expect(cart.subtotal, 8.50);
    expect(cart.profit, closeTo(5.00, 0.001));
    expect(cart.tax, closeTo(1.19, 0.001));
    expect(cart.total, closeTo(9.69, 0.001));
  });
}
