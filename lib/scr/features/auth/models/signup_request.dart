import 'package:equatable/equatable.dart';

class SignupRequest extends Equatable {
  final String email;
  final String password;
  final String firstName;
  final String lastName;
  final String phoneNumber;
  final String companyName;
  final String? companySize;
  final String? industry;

  const SignupRequest({
    required this.email,
    required this.password,
    required this.firstName,
    required this.lastName,
    required this.phoneNumber,
    required this.companyName,
    this.companySize,
    this.industry,
  });

  factory SignupRequest.fromJson(Map<String, dynamic> json) {
    return SignupRequest(
      email: json['email'] as String,
      password: json['password'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      phoneNumber: json['phoneNumber'] as String,
      companyName: json['companyName'] as String,
      companySize: json['companySize'] as String?,
      industry: json['industry'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
      'firstName': firstName,
      'lastName': lastName,
      'phoneNumber': phoneNumber,
      'companyName': companyName,
      if (companySize != null) 'companySize': companySize,
      if (industry != null) 'industry': industry,
    };
  }

  @override
  List<Object?> get props => [
    email,
    password,
    firstName,
    lastName,
    phoneNumber,
    companyName,
    companySize,
    industry,
  ];
}