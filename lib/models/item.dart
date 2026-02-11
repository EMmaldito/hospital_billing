class Item {
  final int? id;
  final String name;
  final double unitPrice;
  final int categoryId;

  Item({
    this.id,
    required this.name,
    required this.unitPrice,
    required this.categoryId,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'unitPrice': unitPrice,
      'categoryId': categoryId,
    };
  }

  factory Item.fromMap(Map<String, dynamic> map) {
    return Item(
      id: map['id'] as int?,
      name: map['name'] as String,
      unitPrice: map['unitPrice'] as double,
      categoryId: map['categoryId'] as int,
    );
  }
}
