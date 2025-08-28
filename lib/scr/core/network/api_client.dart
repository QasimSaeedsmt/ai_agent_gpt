import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/api_endpoints.dart';
import '../constants/storage_keys.dart';
import '../errors/app_exceptions.dart';
import '../errors/error_handler.dart';
import 'network_info.dart';
import 'dio_interceptor.dart';

class ApiClient {
  final Dio _dio;
  final NetworkInfo networkInfo;
  final SharedPreferences sharedPreferences;

  ApiClient({
    required Dio dio,
    required this.networkInfo,
    required this.sharedPreferences,
  }) : _dio = dio {
    _setupDio();
  }

  void _setupDio() {
    _dio.options = BaseOptions(
      baseUrl: ApiEndpoints.baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      sendTimeout: const Duration(seconds: 30),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    );

    _dio.interceptors.add(DioInterceptor(sharedPreferences: sharedPreferences));

    if (kDebugMode) {
      _dio.interceptors.add(LogInterceptor(
        request: true,
        requestBody: true,
        responseBody: true,
        requestHeader: true,
        responseHeader: false,
        error: true,
      ));
    }
  }

  Future<Response> get(
      String path, {
        Map<String, dynamic>? queryParameters,
        Options? options,
        CancelToken? cancelToken,
        ProgressCallback? onReceiveProgress,
      }) async {
    return await _executeRequest(() async {
      if (!await networkInfo.isConnected) {
        throw NetworkException('No internet connection');
      }

      return _dio.get(
        path,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onReceiveProgress: onReceiveProgress,
      );
    });
  }

  Future<Response> post(
      String path, {
        dynamic data,
        Map<String, dynamic>? queryParameters,
        Options? options,
        CancelToken? cancelToken,
        ProgressCallback? onSendProgress,
        ProgressCallback? onReceiveProgress,
      }) async {
    return await _executeRequest(() async {
      if (!await networkInfo.isConnected) {
        throw NetworkException('No internet connection');
      }

      return _dio.post(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
    });
  }

  Future<Response> put(
      String path, {
        dynamic data,
        Map<String, dynamic>? queryParameters,
        Options? options,
        CancelToken? cancelToken,
        ProgressCallback? onSendProgress,
        ProgressCallback? onReceiveProgress,
      }) async {
    return await _executeRequest(() async {
      if (!await networkInfo.isConnected) {
        throw NetworkException('No internet connection');
      }

      return _dio.put(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
    });
  }

  Future<Response> patch(
      String path, {
        dynamic data,
        Map<String, dynamic>? queryParameters,
        Options? options,
        CancelToken? cancelToken,
        ProgressCallback? onSendProgress,
        ProgressCallback? onReceiveProgress,
      }) async {
    return await _executeRequest(() async {
      if (!await networkInfo.isConnected) {
        throw NetworkException('No internet connection');
      }

      return _dio.patch(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
    });
  }

  Future<Response> delete(
      String path, {
        dynamic data,
        Map<String, dynamic>? queryParameters,
        Options? options,
        CancelToken? cancelToken,
      }) async {
    return await _executeRequest(() async {
      if (!await networkInfo.isConnected) {
        throw NetworkException('No internet connection');
      }

      return _dio.delete(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    });
  }

  Future<Response> _executeRequest(Future<Response> Function() request) async {
    try {
      final response = await request();
      return response;
    } on DioException catch (dioError) {
      throw ErrorHandler.handleError(dioError);
    } catch (error) {
      throw ErrorHandler.handleError(error);
    }
  }

  String getAuthToken() {
    return sharedPreferences.getString(StorageKeys.authToken) ?? '';
  }

  void updateAuthToken(String token) {
    sharedPreferences.setString(StorageKeys.authToken, token);
  }

  void removeAuthToken() {
    sharedPreferences.remove(StorageKeys.authToken);
  }

  String getTenantId() {
    return sharedPreferences.getString(StorageKeys.tenantId) ?? '';
  }

  void updateTenantId(String tenantId) {
    sharedPreferences.setString(StorageKeys.tenantId, tenantId);
  }

  void removeTenantId() {
    sharedPreferences.remove(StorageKeys.tenantId);
  }

  void clearAllData() {
    removeAuthToken();
    removeTenantId();
  }
}