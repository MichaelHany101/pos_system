class Product {
  final int? id;
  final String name;
  final String barcode;
  final double cost;
  final double price;
  final int stock;
  final String category;

  const Product({
    this.id,
    required this.name,
    required this.barcode,
    required this.cost,
    required this.price,
    required this.stock,
    required this.category,
  });

  double get profit => price - cost;
  double get profitMargin => price == 0 ? 0 : profit / price;

  Product copyWith({
    int? id,
    String? name,
    String? barcode,
    double? cost,
    double? price,
    int? stock,
    String? category,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      barcode: barcode ?? this.barcode,
      cost: cost ?? this.cost,
      price: price ?? this.price,
      stock: stock ?? this.stock,
      category: category ?? this.category,
    );
  }

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'name': name,
      'barcode': barcode,
      'cost': cost,
      'price': price,
      'stock': stock,
      'category': category,
    };
  }

  factory Product.fromMap(Map<String, Object?> map) {
    return Product(
      id: map['id'] as int?,
      name: map['name'] as String,
      barcode: map['barcode'] as String,
      cost: ((map['cost'] as num?) ?? 0).toDouble(),
      price: (map['price'] as num).toDouble(),
      stock: map['stock'] as int,
      category: map['category'] as String,
    );
  }
}
