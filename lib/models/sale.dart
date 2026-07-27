import 'sale_item.dart';

class Sale {
  final int? id;
  final DateTime createdAt;
  final double subtotal;
  final double tax;
  final double total;
  final double profit;
  final String paymentMethod;
  final List<SaleItem> items;

  const Sale({
    this.id,
    required this.createdAt,
    required this.subtotal,
    required this.tax,
    required this.total,
    required this.profit,
    required this.paymentMethod,
    this.items = const [],
  });

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'created_at': createdAt.toIso8601String(),
      'subtotal': subtotal,
      'tax': tax,
      'total': total,
      'profit': profit,
      'payment_method': paymentMethod,
    };
  }

  factory Sale.fromMap(
    Map<String, Object?> map, {
    List<SaleItem> items = const [],
  }) {
    return Sale(
      id: map['id'] as int?,
      createdAt: DateTime.parse(map['created_at'] as String),
      subtotal: ((map['subtotal'] as num?) ?? 0).toDouble(),
      tax: ((map['tax'] as num?) ?? 0).toDouble(),
      total: (map['total'] as num).toDouble(),
      profit: ((map['profit'] as num?) ?? 0).toDouble(),
      paymentMethod: map['payment_method'] as String,
      items: items,
    );
  }
}
