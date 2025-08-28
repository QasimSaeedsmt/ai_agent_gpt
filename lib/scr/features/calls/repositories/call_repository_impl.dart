import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/constants/api_endpoints.dart';
import '../../../core/constants/storage_keys.dart';
import '../../../core/errors/app_exceptions.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/network_info.dart';
import '../../../core/utilis/logger.dart';
import '../models/call.dart';
import '../models/call_recording.dart';

abstract class CallRepository {
  Future<List<Call>> getCallHistory(String tenantId, CallFilter filter);
  Future<Call> getCallDetails(String callId);
  Future<CallRecording> getCallRecording(String callId);
  Future<String> addCallNote(String callId, String note);
  Future<String> escalateCall(String callId, String agentId);
  Future<Call> makeOutboundCall(String toNumber, String fromNumber, String context);
  Future<String> deleteCall(String callId);
}

class CallRepositoryImpl implements CallRepository {
  final ApiClient apiClient;
  final NetworkInfo networkInfo;
  final SharedPreferences sharedPreferences;

  CallRepositoryImpl({
    required this.apiClient,
    required this.networkInfo,
    required this.sharedPreferences,
  });

  @override
  Future<List<Call>> getCallHistory(String tenantId, CallFilter filter) async {
    try {
      final isConnected = await networkInfo.isConnected;
      if (!isConnected) {
        throw const NetworkException('No internet connection');
      }

      final token = sharedPreferences.getString(StorageKeys.authToken);
      if (token == null) {
        throw const AuthenticationException('User not authenticated');
      }

      final queryParams = <String, dynamic>{
        'tenantId': tenantId,
        'page': filter.page,
        'limit': filter.limit,
      };

      if (filter.status != null) {
        queryParams['status'] = filter.status!.value;
      }

      if (filter.direction != null) {
        queryParams['direction'] = filter.direction!.value;
      }

      if (filter.startDate != null) {
        queryParams['startDate'] = filter.startDate!.toIso8601String();
      }

      if (filter.endDate != null) {
        queryParams['endDate'] = filter.endDate!.toIso8601String();
      }

      if (filter.agentId != null) {
        queryParams['agentId'] = filter.agentId;
      }

      final response = await apiClient.get(
        ApiEndpoints.getCallHistory,
        queryParameters: queryParams,
        options: Options(headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        }),
      );

      if (response.statusCode == 200) {
        final List<dynamic> callsData = response.data['data']['calls'];
        return callsData.map((callJson) => Call.fromJson(callJson)).toList();
      } else {
        throw ServerException('Failed to fetch call history: ${response.statusCode}');
      }
    } on DioException catch (e) {
      Logger.error('Dio error in getCallHistory: ${e.message}');
      if (e.response != null) {
        throw ServerException('Server error: ${e.response!.statusCode}');
      } else {
        throw const NetworkException('Network error occurred');
      }
    } catch (e) {
      Logger.error('Unexpected error in getCallHistory: $e');
      throw AppException('Unexpected error occurred');
    }
  }

  @override
  Future<Call> getCallDetails(String callId) async {
    try {
      final isConnected = await networkInfo.isConnected;
      if (!isConnected) {
        throw  NetworkException('No internet connection');
      }

      final token = sharedPreferences.getString(StorageKeys.authToken);
      if (token == null) {
        throw const AuthenticationException('User not authenticated');
      }

      final response = await apiClient.get(
        '${ApiEndpoints.getCallDetails}/$callId',
        options: Options(headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        }),
      );

      if (response.statusCode == 200) {
        return Call.fromJson(response.data['data']);
      } else {
        throw ServerException('Failed to fetch call details: ${response.statusCode}');
      }
    } on DioException catch (e) {
      Logger.error('Dio error in getCallDetails: ${e.message}');
      if (e.response != null) {
        throw ServerException('Server error: ${e.response!.statusCode}');
      } else {
        throw const NetworkException('Network error occurred');
      }
    } catch (e) {
      Logger.error('Unexpected error in getCallDetails: $e');
      throw AppException('Unexpected error occurred');
    }
  }

  @override
  Future<CallRecording> getCallRecording(String callId) async {
    try {
      final isConnected = await networkInfo.isConnected;
      if (!isConnected) {
        throw const NetworkException('No internet connection');
      }

      final token = sharedPreferences.getString(StorageKeys.authToken);
      if (token == null) {
        throw  AuthenticationException('User not authenticated');
      }

      final response = await apiClient.get(
        '${ApiEndpoints.getCallRecording}/$callId/recording',
        options: Options(headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        }),
      );

      if (response.statusCode == 200) {
        return CallRecording.fromJson(response.data['data']);
      } else {
        throw ServerException('Failed to fetch call recording: ${response.statusCode}');
      }
    } on DioException catch (e) {
      Logger.error('Dio error in getCallRecording: ${e.message}');
      if (e.response != null) {
        throw ServerException('Server error: ${e.response!.statusCode}');
      } else {
        throw const NetworkException('Network error occurred');
      }
    } catch (e) {
      Logger.error('Unexpected error in getCallRecording: $e');
      throw AppException('Unexpected error occurred');
    }
  }

  @override
  Future<String> addCallNote(String callId, String note) async {
    try {
      final isConnected = await networkInfo.isConnected;
      if (!isConnected) {
        throw const NetworkException('No internet connection');
      }

      final token = sharedPreferences.getString(StorageKeys.authToken);
      if (token == null) {
        throw const AuthenticationException('User not authenticated');
      }

      final response = await apiClient.post(
        '${ApiEndpoints.addCallNote}/$callId/notes',
        data: jsonEncode({'note': note}),
        options: Options(headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        }),
      );

      if (response.statusCode == 201) {
        return response.data['data']['noteId'];
      } else {
        throw ServerException('Failed to add call note: ${response.statusCode}');
      }
    } on DioException catch (e) {
      Logger.error('Dio error in addCallNote: ${e.message}');
      if (e.response != null) {
        throw ServerException('Server error: ${e.response!.statusCode}');
      } else {
        throw const NetworkException('Network error occurred');
      }
    } catch (e) {
      Logger.error('Unexpected error in addCallNote: $e');
      throw AppException('Unexpected error occurred');
    }
  }

  @override
  Future<String> escalateCall(String callId, String agentId) async {
    try {
      final isConnected = await networkInfo.isConnected;
      if (!isConnected) {
        throw const NetworkException('No internet connection');
      }

      final token = sharedPreferences.getString(StorageKeys.authToken);
      if (token == null) {
        throw const AuthenticationException('User not authenticated');
      }

      final response = await apiClient.post(
        '${ApiEndpoints.escalateCall}/$callId/escalate',
        data: jsonEncode({'agentId': agentId}),
        options: Options(headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        }),
      );

      if (response.statusCode == 200) {
        return response.data['data']['escalationId'];
      } else {
        throw ServerException('Failed to escalate call: ${response.statusCode}');
      }
    } on DioException catch (e) {
      Logger.error('Dio error in escalateCall: ${e.message}');
      if (e.response != null) {
        throw ServerException('Server error: ${e.response!.statusCode}');
      } else {
        throw const NetworkException('Network error occurred');
      }
    } catch (e) {
      Logger.error('Unexpected error in escalateCall: $e');
      throw AppException('Unexpected error occurred');
    }
  }

  @override
  Future<Call> makeOutboundCall(String toNumber, String fromNumber, String context) async {
    try {
      final isConnected = await networkInfo.isConnected;
      if (!isConnected) {
        throw const NetworkException('No internet connection');
      }

      final token = sharedPreferences.getString(StorageKeys.authToken);
      if (token == null) {
        throw const AuthenticationException('User not authenticated');
      }

      final response = await apiClient.post(
        ApiEndpoints.makeOutboundCall,
        data: jsonEncode({
          'toNumber': toNumber,
          'fromNumber': fromNumber,
          'context': context,
        }),
        options: Options(headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        }),
      );

      if (response.statusCode == 201) {
        return Call.fromJson(response.data['data']);
      } else {
        throw ServerException('Failed to make outbound call: ${response.statusCode}');
      }
    } on DioException catch (e) {
      Logger.error('Dio error in makeOutboundCall: ${e.message}');
      if (e.response != null) {
        throw ServerException('Server error: ${e.response!.statusCode}');
      } else {
        throw const NetworkException('Network error occurred');
      }
    } catch (e) {
      Logger.error('Unexpected error in makeOutboundCall: $e');
      throw AppException('Unexpected error occurred');
    }
  }

  @override
  Future<String> deleteCall(String callId) async {
    try {
      final isConnected = await networkInfo.isConnected;
      if (!isConnected) {
        throw const NetworkException('No internet connection');
      }

      final token = sharedPreferences.getString(StorageKeys.authToken);
      if (token == null) {
        throw const AuthenticationException('User not authenticated');
      }

      final response = await apiClient.delete(
        '${ApiEndpoints.deleteCall}/$callId',
        options: Options(headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        }),
      );

      if (response.statusCode == 200) {
        return response.data['data']['message'];
      } else {
        throw ServerException('Failed to delete call: ${response.statusCode}');
      }
    } on DioException catch (e) {
      Logger.error('Dio error in deleteCall: ${e.message}');
      if (e.response != null) {
        throw ServerException('Server error: ${e.response!.statusCode}');
      } else {
        throw const NetworkException('Network error occurred');
      }
    } catch (e) {
      Logger.error('Unexpected error in deleteCall: $e');
      throw AppException('Unexpected error occurred');
    }
  }
}