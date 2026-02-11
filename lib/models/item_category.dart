class ItemCategory {
  final int? id;
  final String name;

  ItemCategory({
    this.id,
    required this.name,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
    };
  }

  factory ItemCategory.fromMap(Map<String, dynamic> map) {
    return ItemCategory(
      id: map['id'] as int?,
      name: map['name'] as String,
    );
  }
}
