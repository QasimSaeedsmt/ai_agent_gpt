import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import '../../../core/errors/failures.dart';
import '../../../core/utilis/logger.dart';
import '../models/auth_response.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepositoryImpl authRepository;

  AuthBloc({required this.authRepository}) : super(AuthInitial()) {
    on<LoginEvent>(_mapLoginEventToState);
    on<SignupEvent>(_mapSignupEventToState);
    on<LogoutEvent>(_mapLogoutEventToState);
    on<RefreshTokenEvent>(_mapRefreshTokenEventToState);
    on<ForgotPasswordEvent>(_mapForgotPasswordEventToState);
    on<ResetPasswordEvent>(_mapResetPasswordEventToState);
    on<ChangePasswordEvent>(_mapChangePasswordEventToState);
    on<VerifyEmailEvent>(_mapVerifyEmailEventToState);
    on<CheckAuthStatusEvent>(_mapCheckAuthStatusEventToState);
  }

  Future<void> _mapLoginEventToState(
      LoginEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final authResponse = await authRepository.loginUser(
        event.loginRequest.email,
        event.loginRequest.password,
        event.loginRequest.deviceToken,
      );
      emit(AuthAuthenticated(authResponse: authResponse));
    } on Failure catch (failure) {
      Logger.error('Login failure: ${failure.message}');
      emit(AuthError(error: failure.message));
    } catch (error) {
      Logger.error('Unexpected login error: $error');
      emit(AuthError(error: 'An unexpected error occurred during login'));
    }
  }

  Future<void> _mapSignupEventToState(
      SignupEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final authResponse = await authRepository.registerUser(event.signupRequest);
      emit(AuthAuthenticated(authResponse: authResponse));
    } on Failure catch (failure) {
      Logger.error('Signup failure: ${failure.message}');
      emit(AuthError(error: failure.message));
    } catch (error) {
      Logger.error('Unexpected signup error: $error');
      emit(AuthError(error: 'An unexpected error occurred during signup'));
    }
  }

  Future<void> _mapLogoutEventToState(
      LogoutEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      await authRepository.logoutUser();
      emit(AuthUnauthenticated());
    } on Failure catch (failure) {
      Logger.error('Logout failure: ${failure.message}');
      emit(AuthError(error: failure.message));
    } catch (error) {
      Logger.error('Unexpected logout error: $error');
      emit(AuthError(error: 'An unexpected error occurred during logout'));
    }
  }

  Future<void> _mapRefreshTokenEventToState(
      RefreshTokenEvent event, Emitter<AuthState> emit) async {
    try {
      final authResponse = await authRepository.refreshToken(event.refreshToken);
      emit(AuthAuthenticated(authResponse: authResponse));
    } on Failure catch (failure) {
      Logger.error('Refresh token failure: ${failure.message}');
      emit(AuthError(error: failure.message));
    } catch (error) {
      Logger.error('Unexpected refresh token error: $error');
      emit(AuthError(error: 'An unexpected error occurred during token refresh'));
    }
  }

  Future<void> _mapForgotPasswordEventToState(
      ForgotPasswordEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      await authRepository.resetPassword(event.forgotPasswordRequest.email);
      emit(PasswordResetSent(
          message: 'Password reset instructions have been sent to your email'));
    } on Failure catch (failure) {
      Logger.error('Forgot password failure: ${failure.message}');
      emit(AuthError(error: failure.message));
    } catch (error) {
      Logger.error('Unexpected forgot password error: $error');
      emit(AuthError(error: 'An unexpected error occurred'));
    }
  }

  Future<void> _mapResetPasswordEventToState(
      ResetPasswordEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      await authRepository.confirmPasswordReset(
        event.resetPasswordRequest.token,
        event.resetPasswordRequest.newPassword,
        event.resetPasswordRequest.confirmPassword,
      );
      emit(PasswordChanged(message: 'Password has been reset successfully'));
    } on Failure catch (failure) {
      Logger.error('Reset password failure: ${failure.message}');
      emit(AuthError(error: failure.message));
    } catch (error) {
      Logger.error('Unexpected reset password error: $error');
      emit(AuthError(error: 'An unexpected error occurred'));
    }
  }

  Future<void> _mapChangePasswordEventToState(
      ChangePasswordEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      await authRepository.changePassword(
        event.changePasswordRequest.currentPassword,
        event.changePasswordRequest.newPassword,
        event.changePasswordRequest.confirmPassword,
      );
      emit(PasswordChanged(message: 'Password has been changed successfully'));
    } on Failure catch (failure) {
      Logger.error('Change password failure: ${failure.message}');
      emit(AuthError(error: failure.message));
    } catch (error) {
      Logger.error('Unexpected change password error: $error');
      emit(AuthError(error: 'An unexpected error occurred'));
    }
  }

  Future<void> _mapVerifyEmailEventToState(
      VerifyEmailEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      await authRepository.verifyEmail(event.token);
      emit(EmailVerified(message: 'Email has been verified successfully'));
    } on Failure catch (failure) {
      Logger.error('Verify email failure: ${failure.message}');
      emit(AuthError(error: failure.message));
    } catch (error) {
      Logger.error('Unexpected verify email error: $error');
      emit(AuthError(error: 'An unexpected error occurred'));
    }
  }

  Future<void> _mapCheckAuthStatusEventToState(
      CheckAuthStatusEvent event, Emitter<AuthState> emit) async {
    try {
      final isAuthenticated = await authRepository.isAuthenticated();
      if (isAuthenticated) {
        final currentUser = await authRepository.getCurrentUser();
        final currentTenant = await authRepository.getCurrentTenant();
        final authResponse = AuthResponse(
          user: currentUser,
          tenant: currentTenant,
          accessToken: await authRepository.getAccessToken() ?? '',
          refreshToken: await authRepository.getRefreshToken() ?? '',
          accessTokenExpiresAt: DateTime.now().add(const Duration(hours: 1)),
          refreshTokenExpiresAt: DateTime.now().add(const Duration(days: 7)),
        );
        emit(AuthAuthenticated(authResponse: authResponse));
      } else {
        emit(AuthUnauthenticated());
      }
    } on Failure catch (failure) {
      Logger.error('Check auth status failure: ${failure.message}');
      emit(AuthUnauthenticated());
    } catch (error) {
      Logger.error('Unexpected check auth status error: $error');
      emit(AuthUnauthenticated());
    }
  }
}