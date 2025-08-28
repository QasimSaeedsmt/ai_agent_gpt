// lib/src/features/auth/services/auth_service.dart
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/errors/failures.dart';
import '../models/auth_response.dart';
import '../models/tanent.dart';
import '../models/user.dart';

class AuthService {
  static const String _accessTokenKey = 'access_token';
  static const String _refreshTokenKey = 'refresh_token';
  static const String _accessTokenExpiryKey = 'access_token_expiry';
  static const String _refreshTokenExpiryKey = 'refresh_token_expiry';
  static const String _userDataKey = 'user_data';
  static const String _tenantDataKey = 'tenant_data';

  final SharedPreferences sharedPreferences;

  AuthService({required this.sharedPreferences});

  Future<void> saveAuthData(AuthResponse authResponse) async {
    try {
      await sharedPreferences.setString(_accessTokenKey, authResponse.accessToken);
      await sharedPreferences.setString(_refreshTokenKey, authResponse.refreshToken);
      await sharedPreferences.setString(_accessTokenExpiryKey, authResponse.accessTokenExpiresAt.toIso8601String());
      await sharedPreferences.setString(_refreshTokenExpiryKey, authResponse.refreshTokenExpiresAt.toIso8601String());

      final userJson = jsonEncode(authResponse.user.toJson());
      await sharedPreferences.setString(_userDataKey, userJson);

      final tenantJson = jsonEncode(authResponse.tenant.toJson());
      await sharedPreferences.setString(_tenantDataKey, tenantJson);
    } catch (error) {
      throw CacheFailure('Failed to save authentication data: $error');
    }
  }

  Future<void> clearAuthData() async {
    try {
      await sharedPreferences.remove(_accessTokenKey);
      await sharedPreferences.remove(_refreshTokenKey);
      await sharedPreferences.remove(_accessTokenExpiryKey);
      await sharedPreferences.remove(_refreshTokenExpiryKey);
      await sharedPreferences.remove(_userDataKey);
      await sharedPreferences.remove(_tenantDataKey);
    } catch (error) {
      throw CacheFailure('Failed to clear authentication data: $error');
    }
  }

  Future<void> updateTokens(String accessToken, String refreshToken, DateTime accessTokenExpiresAt, DateTime refreshTokenExpiresAt) async {
    try {
      await sharedPreferences.setString(_accessTokenKey, accessToken);
      await sharedPreferences.setString(_refreshTokenKey, refreshToken);
      await sharedPreferences.setString(_accessTokenExpiryKey, accessTokenExpiresAt.toIso8601String());
      await sharedPreferences.setString(_refreshTokenExpiryKey, refreshTokenExpiresAt.toIso8601String());
    } catch (error) {
      throw CacheFailure('Failed to update tokens: $error');
    }
  }

  Future<String> getAccessToken() async {
    try {
      final token = sharedPreferences.getString(_accessTokenKey);
      if (token == null) {
        throw CacheFailure('Access token not found');
      }

      final expiryString = sharedPreferences.getString(_accessTokenExpiryKey);
      if (expiryString != null) {
        final expiry = DateTime.parse(expiryString);
        if (expiry.isBefore(DateTime.now())) {
          throw CacheFailure('Access token has expired');
        }
      }

      return token;
    } on CacheFailure {
      rethrow;
    } catch (error) {
      throw CacheFailure('Failed to retrieve access token: $error');
    }
  }

  Future<String> getRefreshToken() async {
    try {
      final token = sharedPreferences.getString(_refreshTokenKey);
      if (token == null) {
        throw CacheFailure('Refresh token not found');
      }

      final expiryString = sharedPreferences.getString(_refreshTokenExpiryKey);
      if (expiryString != null) {
        final expiry = DateTime.parse(expiryString);
        if (expiry.isBefore(DateTime.now())) {
          throw CacheFailure('Refresh token has expired');
        }
      }

      return token;
    } on CacheFailure {
      rethrow;
    } catch (error) {
      throw CacheFailure('Failed to retrieve refresh token: $error');
    }
  }

  Future<User> getCurrentUser() async {
    try {
      final userJson = sharedPreferences.getString(_userDataKey);
      if (userJson == null) {
        throw CacheFailure('User data not found');
      }

      final userMap = jsonDecode(userJson) as Map<String, dynamic>;
      return User.fromJson(userMap);
    } on CacheFailure {
      rethrow;
    } catch (error) {
      throw CacheFailure('Failed to retrieve user data: $error');
    }
  }

  Future<Tenant> getCurrentTenant() async {
    try {
      final tenantJson = sharedPreferences.getString(_tenantDataKey);
      if (tenantJson == null) {
        throw CacheFailure('Tenant data not found');
      }

      final tenantMap = jsonDecode(tenantJson) as Map<String, dynamic>;
      return Tenant.fromJson(tenantMap);
    } on CacheFailure {
      rethrow;
    } catch (error) {
      throw CacheFailure('Failed to retrieve tenant data: $error');
    }
  }

  Future<bool> isAuthenticated() async {
    try {
      final hasAccessToken = sharedPreferences.containsKey(_accessTokenKey);
      final hasRefreshToken = sharedPreferences.containsKey(_refreshTokenKey);

      if (!hasAccessToken || !hasRefreshToken) {
        return false;
      }

      final accessToken = await getAccessToken();
      final refreshToken = await getRefreshToken();

      return accessToken.isNotEmpty && refreshToken.isNotEmpty;
    } catch (error) {
      return false;
    }
  }

  Future<DateTime> getAccessTokenExpiry() async {
    try {
      final expiryString = sharedPreferences.getString(_accessTokenExpiryKey);
      if (expiryString == null) {
        throw CacheFailure('Access token expiry not found');
      }

      return DateTime.parse(expiryString);
    } on CacheFailure {
      rethrow;
    } catch (error) {
      throw CacheFailure('Failed to retrieve access token expiry: $error');
    }
  }

  Future<DateTime> getRefreshTokenExpiry() async {
    try {
      final expiryString = sharedPreferences.getString(_refreshTokenExpiryKey);
      if (expiryString == null) {
        throw CacheFailure('Refresh token expiry not found');
      }

      return DateTime.parse(expiryString);
    } on CacheFailure {
      rethrow;
    } catch (error) {
      throw CacheFailure('Failed to retrieve refresh token expiry: $error');
    }
  }
}