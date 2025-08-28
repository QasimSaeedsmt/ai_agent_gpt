import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;

import '../../../core/constants/api_endpoints.dart';
import '../../../core/errors/error_handler.dart';
import '../../../core/errors/failures.dart';
import '../../../core/network/network_info.dart';
import '../models/call.dart';
import '../models/call_filter.dart';
import '../models/call_note.dart';
import 'call_repository.dart';

class CallRepositoryImpl implements CallRepository {
  final http.Client client;
  final NetworkInfo networkInfo;
  final ErrorHandler errorHandler;

  CallRepositoryImpl({
    required this.client,
    required this.networkInfo,
    required this.errorHandler,
  });

  @override
  Future<Either<Failure, CallHistoryResponse>> getCallHistory(
      CallFilter filter) async {
    try {
      if (!await networkInfo.isConnected) {
        return Left(NetworkFailure());
      }

      final uri = Uri.parse(ApiEndpoints.getCallHistory).replace(
        queryParameters: filter.toJson()
          ..removeWhere((key, value) => value == null),
      );

      final response = await client.get(
        uri,
        headers: await _getHeaders(),
      );

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        final calls = (jsonData['data']['calls'] as List)
            .map((callJson) => Call.fromJson(callJson))
            .toList();

        return Right(CallHistoryResponse(
          calls: calls,
          hasReachedMax: jsonData['data']['hasReachedMax'] ?? false,
        ));
      } else {
        return Left(errorHandler.handleHttpError(response));
      }
    } catch (e) {
      return Left(errorHandler.handleError(e));
    }
  }

  @override
  Future<Either<Failure, Call>> getCallDetail(String callId) async {
    try {
      if (!await networkInfo.isConnected) {
        return Left(NetworkFailure());
      }

      final uri = Uri.parse('${ApiEndpoints.getCallDetail}/$callId');
      final response = await client.get(
        uri,
        headers: await _getHeaders(),
      );

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        final call = Call.fromJson(jsonData['data']);
        return Right(call);
      } else {
        return Left(errorHandler.handleHttpError(response));
      }
    } catch (e) {
      return Left(errorHandler.handleError(e));
    }
  }

  @override
  Future<Either<Failure, List<CallNote>>> getCallNotes(String callId) async {
    try {
      if (!await networkInfo.isConnected) {
        return Left(NetworkFailure());
      }

      final uri = Uri.parse('${ApiEndpoints.getCallNotes}/$callId');
      final response = await client.get(
        uri,
        headers: await _getHeaders(),
      );

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        final notes = (jsonData['data'] as List)
            .map((noteJson) => CallNote.fromJson(noteJson))
            .toList();

        return Right(notes);
      } else {
        return Left(errorHandler.handleHttpError(response));
      }
    } catch (e) {
      return Left(errorHandler.handleError(e));
    }
  }

  @override
  Future<Either<Failure, CallNote>> addCallNote({
    required String callId,
    required String note,
  }) async {
    try {
      if (!await networkInfo.isConnected) {
        return Left(NetworkFailure());
      }

      final uri = Uri.parse(ApiEndpoints.addCallNote);
      final response = await client.post(
        uri,
        headers: await _getHeaders(),
        body: json.encode({
          'callId': callId,
          'content': note,
        }),
      );

      if (response.statusCode == 201) {
        final jsonData = json.decode(response.body);
        final callNote = CallNote.fromJson(jsonData['data']);
        return Right(callNote);
      } else {
        return Left(errorHandler.handleHttpError(response));
      }
    } catch (e) {
      return Left(errorHandler.handleError(e));
    }
  }

  @override
  Future<Either<Failure, void>> updateCallNote(CallNote note) async {
    try {
      if (!await networkInfo.isConnected) {
        return Left(NetworkFailure());
      }

      final uri = Uri.parse('${ApiEndpoints.updateCallNote}/${note.id}');
      final response = await client.put(
        uri,
        headers: await _getHeaders(),
        body: json.encode(note.toJson()),
      );

      if (response.statusCode == 200) {
        return const Right(null);
      } else {
        return Left(errorHandler.handleHttpError(response));
      }
    } catch (e) {
      return Left(errorHandler.handleError(e));
    }
  }

  @override
  Future<Either<Failure, void>> deleteCallNote(String noteId) async {
    try {
      if (!await networkInfo.isConnected) {
        return Left(NetworkFailure());
      }

      final uri = Uri.parse('${ApiEndpoints.deleteCallNote}/$noteId');
      final response = await client.delete(
        uri,
        headers: await _getHeaders(),
      );

      if (response.statusCode == 200) {
        return const Right(null);
      } else {
        return Left(errorHandler.handleHttpError(response));
      }
    } catch (e) {
      return Left(errorHandler.handleError(e));
    }
  }

  @override
  Future<Either<Failure, void>> makeOutboundCall({
    required String toNumber,
    required String fromNumber,
    required String context,
  }) async {
    try {
      if (!await networkInfo.isConnected) {
        return Left(NetworkFailure());
      }

      final uri = Uri.parse(ApiEndpoints.makeOutboundCall);
      final response = await client.post(
        uri,
        headers: await _getHeaders(),
        body: json.encode({
          'toNumber': toNumber,
          'fromNumber': fromNumber,
          'context': context,
        }),
      );

      if (response.statusCode == 200) {
        return const Right(null);
      } else {
        return Left(errorHandler.handleHttpError(response));
      }
    } catch (e) {
      return Left(errorHandler.handleError(e));
    }
  }

  @override
  Future<Either<Failure, void>> downloadRecording(String callId) async {
    try {
      if (!await networkInfo.isConnected) {
        return Left(NetworkFailure());
      }

      final uri = Uri.parse('${ApiEndpoints.downloadRecording}/$callId');
      final response = await client.get(
        uri,
        headers: await _getHeaders(),
      );

      if (response.statusCode == 200) {
        // Handle file download logic here
        return const Right(null);
      } else {
        return Left(errorHandler.handleHttpError(response));
      }
    } catch (e) {
      return Left(errorHandler.handleError(e));
    }
  }

  @override
  Future<Either<Failure, void>> escalateCall({
    required String callId,
    required String agentId,
  }) async {
    try {
      if (!await networkInfo.isConnected) {
        return Left(NetworkFailure());
      }

      final uri = Uri.parse(ApiEndpoints.escalateCall);
      final response = await client.post(
        uri,
        headers: await _getHeaders(),
        body: json.encode({
          'callId': callId,
          'agentId': agentId,
        }),
      );

      if (response.statusCode == 200) {
        return const Right(null);
      } else {
        return Left(errorHandler.handleHttpError(response));
      }
    } catch (e) {
      return Left(errorHandler.handleError(e));
    }
  }

  Future<Map<String, String>> _getHeaders() async {
    // Implement your header generation logic here
    // Typically includes authentication tokens, content-type, etc.
    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      // 'Authorization': 'Bearer $token',
    };
  }
}