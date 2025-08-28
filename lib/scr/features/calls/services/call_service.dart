
import '../../../core/errors/failures.dart';
import '../../../core/utilis/logger.dart';
import '../models/call.dart';
import '../models/call_recording.dart';
import '../repositories/call_repository_impl.dart';

class CallService {
  final CallRepository callRepository;

  CallService({required this.callRepository});

  Future<List<Call>> getCallHistory(String tenantId, CallFilter filter) async {
    try {
      return await callRepository.getCallHistory(tenantId, filter);
    } on Failure catch (f) {
      Logger.error('Failure in getCallHistory: ${f.message}');
      rethrow;
    } catch (e) {
      Logger.error('Unexpected error in getCallHistory: $e');
      throw Failure('Failed to fetch call history: $e');
    }
  }

  Future<Call> getCallDetails(String callId) async {
    try {
      return await callRepository.getCallDetails(callId);
    } on Failure catch (f) {
      Logger.error('Failure in getCallDetails: ${f.message}');
      rethrow;
    } catch (e) {
      Logger.error('Unexpected error in getCallDetails: $e');
      throw Failure('Failed to fetch call details: $e');
    }
  }

  Future<CallRecording> getCallRecording(String callId) async {
    try {
      return await callRepository.getCallRecording(callId);
    } on Failure catch (f) {
      Logger.error('Failure in getCallRecording: ${f.message}');
      rethrow;
    } catch (e) {
      Logger.error('Unexpected error in getCallRecording: $e');
      throw Failure('Failed to fetch call recording: $e');
    }
  }

  Future<String> addCallNote(String callId, String note) async {
    try {
      return await callRepository.addCallNote(callId, note);
    } on Failure catch (f) {
      Logger.error('Failure in addCallNote: ${f.message}');
      rethrow;
    } catch (e) {
      Logger.error('Unexpected error in addCallNote: $e');
      throw Failure('Failed to add call note: $e');
    }
  }

  Future<String> escalateCall(String callId, String agentId) async {
    try {
      return await callRepository.escalateCall(callId, agentId);
    } on Failure catch (f) {
      Logger.error('Failure in escalateCall: ${f.message}');
      rethrow;
    } catch (e) {
      Logger.error('Unexpected error in escalateCall: $e');
      throw Failure('Failed to escalate call: $e');
    }
  }

  Future<Call> makeOutboundCall(String toNumber, String fromNumber, String context) async {
    try {
      return await callRepository.makeOutboundCall(toNumber, fromNumber, context);
    } on Failure catch (f) {
      Logger.error('Failure in makeOutboundCall: ${f.message}');
      rethrow;
    } catch (e) {
      Logger.error('Unexpected error in makeOutboundCall: $e');
      throw Failure('Failed to make outbound call: $e');
    }
  }

  Future<String> deleteCall(String callId) async {
    try {
      return await callRepository.deleteCall(callId);
    } on Failure catch (f) {
      Logger.error('Failure in deleteCall: ${f.message}');
      rethrow;
    } catch (e) {
      Logger.error('Unexpected error in deleteCall: $e');
      throw Failure('Failed to delete call: $e');
    }
  }
}