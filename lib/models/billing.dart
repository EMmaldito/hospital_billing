class Billing {
  final int? id;
  final int patientId;
  final DateTime dateTime;
  final double totalAmount;
  final String? discountType;
  final double discountAmount;
  final double finalTotal;

  Billing({
    this.id,
    required this.patientId,
    required this.dateTime,
    required this.totalAmount,
    this.discountType,
    required this.discountAmount,
    required this.finalTotal,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'patientId': patientId,
      'dateTime': dateTime.toIso8601String(),
      'totalAmount': totalAmount,
      'discountType': discountType,
      'discountAmount': discountAmount,
      'finalTotal': finalTotal,
    };
  }

  factory Billing.fromMap(Map<String, dynamic> map) {
    return Billing(
      id: map['id'] as int?,
      patientId: map['patientId'] as int,
      dateTime: DateTime.parse(map['dateTime'] as String),
      totalAmount: map['totalAmount'] as double,
      discountType: map['discountType'] as String?,
      discountAmount: map['discountAmount'] as double,
      finalTotal: map['finalTotal'] as double,
    );
  }
}
