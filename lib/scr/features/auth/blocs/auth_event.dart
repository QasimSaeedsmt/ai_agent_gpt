import 'package:equatable/equatable.dart';
import '../models/login_request.dart';
import '../models/signup_request.dart';
import '../models/forgot_password_request.dart';
import '../models/reset_password_request.dart';
import '../models/change_password_request.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object> get props => [];
}

class LoginEvent extends AuthEvent {
  final LoginRequest loginRequest;

  const LoginEvent({required this.loginRequest});

  @override
  List<Object> get props => [loginRequest];
}

class SignupEvent extends AuthEvent {
  final SignupRequest signupRequest;

  const SignupEvent({required this.signupRequest});

  @override
  List<Object> get props => [signupRequest];
}

class LogoutEvent extends AuthEvent {}

class RefreshTokenEvent extends AuthEvent {
  final String refreshToken;

  const RefreshTokenEvent({required this.refreshToken});

  @override
  List<Object> get props => [refreshToken];
}

class ForgotPasswordEvent extends AuthEvent {
  final ForgotPasswordRequest forgotPasswordRequest;

  const ForgotPasswordEvent({required this.forgotPasswordRequest});

  @override
  List<Object> get props => [forgotPasswordRequest];
}

class ResetPasswordEvent extends AuthEvent {
  final ResetPasswordRequest resetPasswordRequest;

  const ResetPasswordEvent({required this.resetPasswordRequest});

  @override
  List<Object> get props => [resetPasswordRequest];
}

class ChangePasswordEvent extends AuthEvent {
  final ChangePasswordRequest changePasswordRequest;

  const ChangePasswordEvent({required this.changePasswordRequest});

  @override
  List<Object> get props => [changePasswordRequest];
}

class VerifyEmailEvent extends AuthEvent {
  final String token;

  const VerifyEmailEvent({required this.token});

  @override
  List<Object> get props => [token];
}

class CheckAuthStatusEvent extends AuthEvent {}