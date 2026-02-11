class BillingItem {
  final int? id;
  final int billingId;
  final int itemId;
  final String itemName;
  final int quantity;
  final double unitPrice;
  final double subtotal;

  BillingItem({
    this.id,
    required this.billingId,
    required this.itemId,
    required this.itemName,
    required this.quantity,
    required this.unitPrice,
    required this.subtotal,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'billingId': billingId,
      'itemId': itemId,
      'itemName': itemName,
      'quantity': quantity,
      'unitPrice': unitPrice,
      'subtotal': subtotal,
    };
  }

  factory BillingItem.fromMap(Map<String, dynamic> map) {
    return BillingItem(
      id: map['id'] as int?,
      billingId: map['billingId'] as int,
      itemId: map['itemId'] as int,
      itemName: map['itemName'] as String,
      quantity: map['quantity'] as int,
      unitPrice: map['unitPrice'] as double,
      subtotal: map['subtotal'] as double,
    );
  }
}
