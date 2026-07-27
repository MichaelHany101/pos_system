class ReturnRecord {
  final int? id;
  final int saleId;
  final int saleItemId;
  final int productId;
  final String productName;
  final int quantity;
  final double refundAmount;
  final DateTime createdAt;
  final String reason;

  const ReturnRecord({
    this.id,
    required this.saleId,
    required this.saleItemId,
    required this.productId,
    required this.productName,
    required this.quantity,
    required this.refundAmount,
    required this.createdAt,
    required this.reason,
  });

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'sale_id': saleId,
      'sale_item_id': saleItemId,
      'product_id': productId,
      'product_name': productName,
      'quantity': quantity,
      'refund_amount': refundAmount,
      'created_at': createdAt.toIso8601String(),
      'reason': reason,
    };
  }

  factory ReturnRecord.fromMap(Map<String, Object?> map) {
    return ReturnRecord(
      id: map['id'] as int?,
      saleId: map['sale_id'] as int,
      saleItemId: map['sale_item_id'] as int,
      productId: map['product_id'] as int,
      productName: map['product_name'] as String,
      quantity: map['quantity'] as int,
      refundAmount: (map['refund_amount'] as num).toDouble(),
      createdAt: DateTime.parse(map['created_at'] as String),
      reason: map['reason'] as String,
    );
  }
}
