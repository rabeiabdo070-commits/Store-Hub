class UserModel {
  final String id;
  final String email;
  final String? name;
  final String? phone;
  final String? address;

  UserModel({
    required this.id,
    required this.email,
    this.name,
    this.phone,
    this.address,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'email': email,
      'name': name ?? '',
      'phone': phone ?? '',
      'address': address ?? '',
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] ?? '',
      email: map['email'] ?? '',
      name: map['name'] ?? '',
      phone: map['phone'] ?? '',
      address: map['address'] ?? '',
    );
  }
}
