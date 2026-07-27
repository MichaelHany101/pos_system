class Category {
  final int? id;
  final String name;
  final int productCount;

  const Category({this.id, required this.name, this.productCount = 0});

  Map<String, Object?> toMap() {
    return {'id': id, 'name': name};
  }

  factory Category.fromMap(Map<String, Object?> map) {
    return Category(
      id: map['id'] as int?,
      name: map['name'] as String,
      productCount: (map['product_count'] as int?) ?? 0,
    );
  }
}
