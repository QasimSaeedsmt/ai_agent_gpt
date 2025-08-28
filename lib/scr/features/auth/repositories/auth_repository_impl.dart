// lib/src/features/auth/repositories/auth_repository_impl.dart
import 'dart:convert';
import '../../../core/constants/api_endpoints.dart';
import '../../../core/errors/failures.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/network_info.dart';
import '../../../core/utilis/logger.dart';
import '../models/auth_response.dart';
import '../models/login_request.dart';
import '../models/signup_request.dart';
import '../models/user.dart';
import '../services/auth_service.dart';

class AuthRepositoryImpl {
  final AuthService authService;
  final ApiClient apiClient;
  final NetworkInfo networkInfo;

  AuthRepositoryImpl({
    required this.authService,
    required this.apiClient,
    required this.networkInfo,
  });

  Future<AuthResponse> loginUser(String email, String password, String? deviceToken) async {
    try {
      if (!await networkInfo.isConnected) {
        throw NetworkFailure('No internet connection');
      }

      final loginRequest = LoginRequest(
        email: email,
        password: password,
        deviceToken: deviceToken,
      );

      final response = await apiClient.post(
        ApiEndpoints.login,
        data: loginRequest.toJson(),
      );

      if (response.statusCode == 200) {
        final authResponse = AuthResponse.fromJson(response.data);

        await authService.saveAuthData(authResponse);

        return authResponse;
      } else {
        throw ServerFailure('Login failed: ${response.statusCode}');
      }
    } on Failure {
      rethrow;
    } catch (error) {
      Logger.error('Login repository error: $error');
      throw ServerFailure('An unexpected error occurred during login');
    }
  }

  Future<AuthResponse> registerUser(SignupRequest signupRequest) async {
    try {
      if (!await networkInfo.isConnected) {
        throw NetworkFailure('No internet connection');
      }

      final response = await apiClient.post(
        ApiEndpoints.register,
        data: signupRequest.toJson(),
      );

      if (response.statusCode == 201) {
        final authResponse = AuthResponse.fromJson(response.data);

        await authService.saveAuthData(authResponse);

        return authResponse;
      } else {
        throw ServerFailure('Registration failed: ${response.statusCode}');
      }
    } on Failure {
      rethrow;
    } catch (error) {
      Logger.error('Register repository error: $error');
      throw ServerFailure('An unexpected error occurred during registration');
    }
  }

  Future<void> logoutUser() async {
    try {
      if (await networkInfo.isConnected) {
        await apiClient.post(
          ApiEndpoints.logout,
          data: {
            'refreshToken': await authService.getRefreshToken(),
          },
        );
      }

      await authService.clearAuthData();
    } on Failure {
      await authService.clearAuthData();
      rethrow;
    } catch (error) {
      Logger.error('Logout repository error: $error');
      await authService.clearAuthData();
      throw ServerFailure('An unexpected error occurred during logout');
    }
  }

  Future<AuthResponse> refreshToken(String refreshToken) async {
    try {
      if (!await networkInfo.isConnected) {
        throw NetworkFailure('No internet connection');
      }

      final response = await apiClient.post(
        ApiEndpoints.refreshToken,
        data: {'refreshToken': refreshToken},
      );

      if (response.statusCode == 200) {
        final authResponse = AuthResponse.fromJson(response.data);

        await authService.updateTokens(
          authResponse.accessToken,
          authResponse.refreshToken,
          authResponse.accessTokenExpiresAt,
          authResponse.refreshTokenExpiresAt,
        );

        return authResponse;
      } else {
        throw ServerFailure('Token refresh failed: ${response.statusCode}');
      }
    } on Failure {
      rethrow;
    } catch (error) {
      Logger.error('Refresh token repository error: $error');
      throw ServerFailure('An unexpected error occurred during token refresh');
    }
  }

  Future<void> resetPassword(String email) async {
    try {
      if (!await networkInfo.isConnected) {
        throw NetworkFailure('No internet connection');
      }

      final response = await apiClient.post(
        ApiEndpoints.forgotPassword,
        data: {'email': email},
      );

      if (response.statusCode != 200) {
        throw ServerFailure('Password reset request failed: ${response.statusCode}');
      }
    } on Failure {
      rethrow;
    } catch (error) {
      Logger.error('Reset password repository error: $error');
      throw ServerFailure('An unexpected error occurred during password reset');
    }
  }

  Future<void> confirmPasswordReset(String token, String newPassword, String confirmPassword) async {
    try {
      if (!await networkInfo.isConnected) {
        throw NetworkFailure('No internet connection');
      }

      final response = await apiClient.post(
        ApiEndpoints.resetPassword,
        data: {
          'token': token,
          'newPassword': newPassword,
          'confirmPassword': confirmPassword,
        },
      );

      if (response.statusCode != 200) {
        throw ServerFailure('Password reset confirmation failed: ${response.statusCode}');
      }
    } on Failure {
      rethrow;
    } catch (error) {
      Logger.error('Confirm password reset repository error: $error');
      throw ServerFailure('An unexpected error occurred during password reset confirmation');
    }
  }

  Future<void> changePassword(String currentPassword, String newPassword, String confirmPassword) async {
    try {
      if (!await networkInfo.isConnected) {
        throw NetworkFailure('No internet connection');
      }

      final response = await apiClient.post(
        ApiEndpoints.changePassword,
        data: {
          'currentPassword': currentPassword,
          'newPassword': newPassword,
          'confirmPassword': confirmPassword,
        },
      );

      if (response.statusCode != 200) {
        throw ServerFailure('Password change failed: ${response.statusCode}');
      }
    } on Failure {
      rethrow;
    } catch (error) {
      Logger.error('Change password repository error: $error');
      throw ServerFailure('An unexpected error occurred during password change');
    }
  }

  Future<void> verifyEmail(String token) async {
    try {
      if (!await networkInfo.isConnected) {
        throw NetworkFailure('No internet connection');
      }

      final response = await apiClient.post(
        ApiEndpoints.verifyEmail,
        data: {'token': token},
      );

      if (response.statusCode != 200) {
        throw ServerFailure('Email verification failed: ${response.statusCode}');
      }
    } on Failure {
      rethrow;
    } catch (error) {
      Logger.error('Verify email repository error: $error');
      throw ServerFailure('An unexpected error occurred during email verification');
    }
  }

  Future<void> resendVerificationEmail(String email) async {
    try {
      if (!await networkInfo.isConnected) {
        throw NetworkFailure('No internet connection');
      }

      final response = await apiClient.post(
        ApiEndpoints.resendVerificationEmail,
        data: {'email': email},
      );

      if (response.statusCode != 200) {
        throw ServerFailure('Resend verification email failed: ${response.statusCode}');
      }
    } on Failure {
      rethrow;
    } catch (error) {
      Logger.error('Resend verification email repository error: $error');
      throw ServerFailure('An unexpected error occurred while resending verification email');
    }
  }

  Future<User> getCurrentUser() async {
    try {
      final userData = await authService.getCurrentUser();
      return userData;
    } on Failure {
      rethrow;
    } catch (error) {
      Logger.error('Get current user repository error: $error');
      throw CacheFailure('Failed to retrieve current user data');
    }
  }

  Future<Tenant> getCurrentTenant() async {
    try {
      final tenantData = await authService.getCurrentTenant();
      return tenantData;
    } on Failure {
      rethrow;
    } catch (error) {
      Logger.error('Get current tenant repository error: $error');
      throw CacheFailure('Failed to retrieve current tenant data');
    }
  }

  Future<bool> isAuthenticated() async {
    try {
      final isAuthenticated = await authService.isAuthenticated();
      return isAuthenticated;
    } on Failure {
      rethrow;
    } catch (error) {
      Logger.error('Is authenticated repository error: $error');
      throw CacheFailure('Failed to check authentication status');
    }
  }

  Future<String> getAccessToken() async {
    try {
      final accessToken = await authService.getAccessToken();
      return accessToken;
    } on Failure {
      rethrow;
    } catch (error) {
      Logger.error('Get access token repository error: $error');
      throw CacheFailure('Failed to retrieve access token');
    }
  }

  Future<String> getRefreshToken() async {
    try {
      final refreshToken = await authService.getRefreshToken();
      return refreshToken;
    } on Failure {
      rethrow;
    } catch (error) {
      Logger.error('Get refresh token repository error: $error');
      throw CacheFailure('Failed to retrieve refresh token');
    }
  }
}