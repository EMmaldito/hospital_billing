class Patient {
  final int? id;
  final String name;
  final int? age;
  final String? gender;
  final String? contactNumber;
  final String? address;

  Patient({
    this.id,
    required this.name,
    this.age,
    this.gender,
    this.contactNumber,
    this.address,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'age': age,
      'gender': gender,
      'contactNumber': contactNumber,
      'address': address,
    };
  }

  factory Patient.fromMap(Map<String, dynamic> map) {
    return Patient(
      id: map['id'] as int?,
      name: map['name'] as String,
      age: map['age'] as int?,
      gender: map['gender'] as String?,
      contactNumber: map['contactNumber'] as String?,
      address: map['address'] as String?,
    );
  }
}
