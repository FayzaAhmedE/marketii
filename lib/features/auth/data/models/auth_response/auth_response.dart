import 'dart:convert';

import 'user.dart';

class AuthResponse {
  String? message;
  String? token;
  User? user;

  AuthResponse({this.message, this.token, this.user});


  factory AuthResponse.fromMap(Map<String, dynamic> data) => AuthResponse(
    message: data['message'] as String?,
    token: data['token'] as String?,
    user: data['user'] == null
        ? null
        : User.fromMap(data['user'] as Map<String, dynamic>),
  );

  Map<String, dynamic> toMap() => {
    'message': message,
    'token': token,
    'user': user?.toMap(),
  };

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [AuthResponse].
  factory AuthResponse.fromJson(String data) {
    return AuthResponse.fromMap(json.decode(data) as Map<String, dynamic>);
  }

  /// `dart:convert`
  ///
  /// Converts [AuthResponse] to a JSON string.
  String toJson() => json.encode(toMap());
}
