import 'dart:async';
import 'package:dio/dio.dart';
import 'app_exceptions.dart';
import 'failures.dart';

class ErrorHandler {
  static Failure handleError(dynamic error) {
    if (error is DioException) {
      return _handleDioError(error);
    } else if (error is AppException) {
      return _handleAppException(error);
    } else if (error is FormatException) {
      return FormatFailure('Invalid data format');
    } else if (error is TimeoutException) {
      return TimeoutFailure('Request timed out');
    } else {
      return UnexpectedFailure('An unexpected error occurred: ${error.toString()}');
    }
  }

  static Failure _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return TimeoutFailure('Request timed out');
      case DioExceptionType.badCertificate:
        return NetworkFailure('Invalid security certificate');
      case DioExceptionType.badResponse:
        return _handleResponseError(error);
      case DioExceptionType.cancel:
        return NetworkFailure('Request was cancelled');
      case DioExceptionType.connectionError:
        return NetworkFailure('No internet connection');
      case DioExceptionType.unknown:
        return NetworkFailure('Unknown network error: ${error.message}');
    }
  }

  static Failure _handleResponseError(DioException error) {
    final response = error.response;
    final statusCode = response?.statusCode;
    final data = response?.data;

    if (statusCode == null) {
      return ServerFailure('No response from server', 0);
    }

    switch (statusCode) {
      case 400:
        return ValidationFailure(
          data?['message'] ?? 'Bad request',
          code: data?['code']?.toString(),
        );
      case 401:
        return AuthenticationFailure(
          data?['message'] ?? 'Unauthorized access',
          code: data?['code']?.toString(),
        );
      case 403:
        return AuthorizationFailure(
          data?['message'] ?? 'Access forbidden',
          code: data?['code']?.toString(),
        );
      case 404:
        return ServerFailure(
          data?['message'] ?? 'Resource not found',
          statusCode,
          code: data?['code']?.toString(),
        );
      case 409:
        return ServerFailure(
          data?['message'] ?? 'Conflict occurred',
          statusCode,
          code: data?['code']?.toString(),
        );
      case 500:
        return ServerFailure(
          data?['message'] ?? 'Internal server error',
          statusCode,
          code: data?['code']?.toString(),
        );
      case 502:
        return ServerFailure(
          data?['message'] ?? 'Bad gateway',
          statusCode,
          code: data?['code']?.toString(),
        );
      case 503:
        return ServerFailure(
          data?['message'] ?? 'Service unavailable',
          statusCode,
          code: data?['code']?.toString(),
        );
      default:
        return ServerFailure(
          data?['message'] ?? 'Server error with status code $statusCode',
          statusCode,
          code: data?['code']?.toString(),
        );
    }
  }

  static Failure _handleAppException(AppException exception) {
    if (exception is NetworkException) {
      return NetworkFailure(exception.message, code: exception.code);
    } else if (exception is ValidationException) {
      return ValidationFailure(exception.message, code: exception.code);
    } else if (exception is AuthenticationException) {
      return AuthenticationFailure(exception.message, code: exception.code);
    } else if (exception is AuthorizationException) {
      return AuthorizationFailure(exception.message, code: exception.code);
    } else if (exception is ServerException) {
      return ServerFailure(exception.message, exception.statusCode, code: exception.code);
    } else if (exception is CacheException) {
      return CacheFailure(exception.message, code: exception.code);
    } else if (exception is FormatException) {
      return FormatFailure(exception.message, code: exception.code);
    } else if (exception is TimeoutException) {
      return TimeoutFailure(exception.message, code: exception.code);
    } else {
      return UnexpectedFailure(exception.message, code: exception.code);
    }
  }

  static String getErrorMessage(Failure failure) {
    return failure.message;
  }

  static bool isNetworkError(Failure failure) {
    return failure is NetworkFailure || failure is TimeoutFailure;
  }

  static bool isServerError(Failure failure) {
    return failure is ServerFailure;
  }

  static bool isAuthenticationError(Failure failure) {
    return failure is AuthenticationFailure;
  }

  static bool isAuthorizationError(Failure failure) {
    return failure is AuthorizationFailure;
  }

  static Future<T> executeWithErrorHandling<T>(Future<T> Function() computation) async {
    try {
      return await computation();
    } catch (error, stackTrace) {
      final failure = handleError(error);
      throw failure;
    }
  }
}