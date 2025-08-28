import 'package:equatable/equatable.dart';

class LoginRequest extends Equatable {
  final String email;
  final String password;
  final String? deviceToken;

  const LoginRequest({
    required this.email,
    required this.password,
    this.deviceToken,
  });

  factory LoginRequest.fromJson(Map<String, dynamic> json) {
    return LoginRequest(
      email: json['email'] as String,
      password: json['password'] as String,
      deviceToken: json['deviceToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
      if (deviceToken != null) 'deviceToken': deviceToken,
    };
  }

  @override
  List<Object?> get props => [email, password, deviceToken];
}