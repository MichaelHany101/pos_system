class SaleItem {
  final int? id;
  final int saleId;
  final int productId;
  final String productName;
  final int quantity;
  final double unitPrice;
  final double unitCost;
  final int returnedQuantity;

  const SaleItem({
    this.id,
    required this.saleId,
    required this.productId,
    required this.productName,
    required this.quantity,
    required this.unitPrice,
    required this.unitCost,
    this.returnedQuantity = 0,
  });

  double get lineTotal => unitPrice * quantity;
  double get lineCost => unitCost * quantity;
  double get lineProfit => lineTotal - lineCost;
  int get returnableQuantity => quantity - returnedQuantity;

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'sale_id': saleId,
      'product_id': productId,
      'product_name': productName,
      'quantity': quantity,
      'unit_price': unitPrice,
      'unit_cost': unitCost,
      'returned_quantity': returnedQuantity,
    };
  }

  factory SaleItem.fromMap(Map<String, Object?> map) {
    return SaleItem(
      id: map['id'] as int?,
      saleId: map['sale_id'] as int,
      productId: map['product_id'] as int,
      productName: map['product_name'] as String,
      quantity: map['quantity'] as int,
      unitPrice: (map['unit_price'] as num).toDouble(),
      unitCost: ((map['unit_cost'] as num?) ?? 0).toDouble(),
      returnedQuantity: (map['returned_quantity'] as int?) ?? 0,
    );
  }
}
