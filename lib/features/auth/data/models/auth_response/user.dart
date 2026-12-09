import 'dart:convert';

class User {
  String? name;
  String? phone;
  String? email;
  String? role;
  String? image;

  User({this.name, this.phone, this.email, this.role, this.image});

  @override
  String toString() {
    return 'User(name: $name, phone: $phone, email: $email, role: $role, image: $image)';
  }

  factory User.fromMap(Map<String, dynamic> data) => User(
    name: data['name'] as String?,
    phone: data['phone'] as String?,
    email: data['email'] as String?,
    role: data['role'] as String?,
    image: data['image'] as String?,
  );

  Map<String, dynamic> toMap() => {
    'name': name,
    'phone': phone,
    'email': email,
    'role': role,
    'image': image,
  };

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [User].
  factory User.fromJson(String data) {
    return User.fromMap(json.decode(data) as Map<String, dynamic>);
  }

  /// `dart:convert`
  ///
  /// Converts [User] to a JSON string.
  String toJson() => json.encode(toMap());
}
