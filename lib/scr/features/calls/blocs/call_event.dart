import 'package:equatable/equatable.dart';

import '../models/call.dart';
import '../models/call_filter.dart';
import '../models/call_note.dart';

abstract class CallEvent extends Equatable {
  const CallEvent();

  @override
  List<Object> get props => [];
}

class LoadCalls extends CallEvent {
  final CallFilter filter;

  const LoadCalls({required this.filter});

  @override
  List<Object> get props => [filter];
}

class LoadCallDetail extends CallEvent {
  final String callId;

  const LoadCallDetail({required this.callId});

  @override
  List<Object> get props => [callId];
}

class MakeOutboundCall extends CallEvent {
  final String toNumber;
  final String fromNumber;
  final String context;

  const MakeOutboundCall({
    required this.toNumber,
    required this.fromNumber,
    required this.context,
  });

  @override
  List<Object> get props => [toNumber, fromNumber, context];
}

class AddCallNote extends CallEvent {
  final String callId;
  final String note;

  const AddCallNote({required this.callId, required this.note});

  @override
  List<Object> get props => [callId, note];
}

class UpdateCallNote extends CallEvent {
  final CallNote note;

  const UpdateCallNote({required this.note});

  @override
  List<Object> get props => [note];
}

class DeleteCallNote extends CallEvent {
  final String noteId;

  const DeleteCallNote({required this.noteId});

  @override
  List<Object> get props => [noteId];
}

class DownloadRecording extends CallEvent {
  final String callId;

  const DownloadRecording({required this.callId});

  @override
  List<Object> get props => [callId];
}

class EscalateCall extends CallEvent {
  final String callId;
  final String agentId;

  const EscalateCall({required this.callId, required this.agentId});

  @override
  List<Object> get props => [callId, agentId];
}

class UpdateCallFilter extends CallEvent {
  final CallFilter filter;

  const UpdateCallFilter({required this.filter});

  @override
  List<Object> get props => [filter];
}

class RefreshCalls extends CallEvent {
  const RefreshCalls();
}

class ResetCallState extends CallEvent {
  const ResetCallState();
}