import 'package:equatable/equatable.dart';
import '../models/auth_response.dart';
import '../models/user.dart';

abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object> get props => [];
}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthAuthenticated extends AuthState {
  final AuthResponse authResponse;

  const AuthAuthenticated({required this.authResponse});

  @override
  List<Object> get props => [authResponse];
}

class AuthUnauthenticated extends AuthState {}

class AuthSuccess extends AuthState {
  final String message;

  const AuthSuccess({required this.message});

  @override
  List<Object> get props => [message];
}

class AuthError extends AuthState {
  final String error;

  const AuthError({required this.error});

  @override
  List<Object> get props => [error];
}

class PasswordResetSent extends AuthState {
  final String message;

  const PasswordResetSent({required this.message});

  @override
  List<Object> get props => [message];
}

class EmailVerified extends AuthState {
  final String message;

  const EmailVerified({required this.message});

  @override
  List<Object> get props => [message];
}

class PasswordChanged extends AuthState {
  final String message;

  const PasswordChanged({required this.message});

  @override
  List<Object> get props => [message];
}