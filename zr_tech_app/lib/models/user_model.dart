class UserModel {
  final String uid;
  final String name;
  final String storeName;
  final String wilaya;
  final String email;
  final String phone;
  final String status;
  final String role;

  UserModel({
    required this.uid,
    required this.name,
    this.storeName = '',
    this.wilaya = '',
    required this.email,
    required this.phone,
    this.status = 'pending',
    this.role = 'user',
  });

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'storeName': storeName,
      'wilaya': wilaya,
      'email': email,
      'phone': phone,
      'status': status,
      'role': role,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'] ?? '',
      name: map['name'] ?? '',
      storeName: map['storeName'] ?? '',
      wilaya: map['wilaya'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      status: map['status'] ?? 'pending',
      role: map['role'] ?? 'user',
    );
  }
}
