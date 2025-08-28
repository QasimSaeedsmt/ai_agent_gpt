import 'package:equatable/equatable.dart';

class VerifyEmailRequest extends Equatable {
  final String token;

  const VerifyEmailRequest({
    required this.token,
  });

  factory VerifyEmailRequest.fromJson(Map<String, dynamic> json) {
    return VerifyEmailRequest(
      token: json['token'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'token': token,
    };
  }

  @override
  List<Object?> get props => [token];
}