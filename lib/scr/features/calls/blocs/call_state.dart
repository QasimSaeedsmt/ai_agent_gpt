import 'package:equatable/equatable.dart';

import '../../../core/errors/failures.dart';
import '../models/call.dart';
import '../models/call_filter.dart';
import '../models/call_note.dart';

enum CallStatus { initial, loading, success, failure }

class CallState extends Equatable {
  final CallStatus status;
  final List<Call> calls;
  final Call? currentCall;
  final List<CallNote> callNotes;
  final CallFilter filter;
  final bool hasReachedMax;
  final Failure? failure;
  final bool isMakingCall;
  final bool isAddingNote;
  final bool isDownloadingRecording;

  const CallState({
    this.status = CallStatus.initial,
    this.calls = const [],
    this.currentCall,
    this.callNotes = const [],
    required this.filter,
    this.hasReachedMax = false,
    this.failure,
    this.isMakingCall = false,
    this.isAddingNote = false,
    this.isDownloadingRecording = false,
  });

  CallState copyWith({
    CallStatus? status,
    List<Call>? calls,
    Call? currentCall,
    List<CallNote>? callNotes,
    CallFilter? filter,
    bool? hasReachedMax,
    Failure? failure,
    bool? isMakingCall,
    bool? isAddingNote,
    bool? isDownloadingRecording,
  }) {
    return CallState(
      status: status ?? this.status,
      calls: calls ?? this.calls,
      currentCall: currentCall ?? this.currentCall,
      callNotes: callNotes ?? this.callNotes,
      filter: filter ?? this.filter,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      failure: failure ?? this.failure,
      isMakingCall: isMakingCall ?? this.isMakingCall,
      isAddingNote: isAddingNote ?? this.isAddingNote,
      isDownloadingRecording: isDownloadingRecording ?? this.isDownloadingRecording,
    );
  }

  @override
  List<Object?> get props => [
    status,
    calls,
    currentCall,
    callNotes,
    filter,
    hasReachedMax,
    failure,
    isMakingCall,
    isAddingNote,
    isDownloadingRecording,
  ];
}