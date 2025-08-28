import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../repositories/call_repository.dart';
import 'call_event.dart';
import 'call_state.dart';

class CallBloc extends Bloc<CallEvent, CallState> {
  final CallRepository callRepository;

  CallBloc({required this.callRepository})
      : super(CallState(filter: CallFilter())) {
    on<LoadCalls>(_onLoadCalls);
    on<LoadCallDetail>(_onLoadCallDetail);
    on<MakeOutboundCall>(_onMakeOutboundCall);
    on<AddCallNote>(_onAddCallNote);
    on<UpdateCallNote>(_onUpdateCallNote);
    on<DeleteCallNote>(_onDeleteCallNote);
    on<DownloadRecording>(_onDownloadRecording);
    on<EscalateCall>(_onEscalateCall);
    on<UpdateCallFilter>(_onUpdateCallFilter);
    on<RefreshCalls>(_onRefreshCalls);
    on<ResetCallState>(_onResetCallState);
  }

  Future<void> _onLoadCalls(LoadCalls event, Emitter<CallState> emit) async {
    try {
      emit(state.copyWith(status: CallStatus.loading));

      final result = await callRepository.getCallHistory(event.filter);

      emit(state.copyWith(
        status: CallStatus.success,
        calls: result.calls,
        hasReachedMax: result.hasReachedMax,
        filter: event.filter,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: CallStatus.failure,
        failure: e as Failure,
      ));
    }
  }

  Future<void> _onLoadCallDetail(
      LoadCallDetail event, Emitter<CallState> emit) async {
    try {
      emit(state.copyWith(status: CallStatus.loading));

      final call = await callRepository.getCallDetail(event.callId);
      final notes = await callRepository.getCallNotes(event.callId);

      emit(state.copyWith(
        status: CallStatus.success,
        currentCall: call,
        callNotes: notes,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: CallStatus.failure,
        failure: e as Failure,
      ));
    }
  }

  Future<void> _onMakeOutboundCall(
      MakeOutboundCall event, Emitter<CallState> emit) async {
    try {
      emit(state.copyWith(isMakingCall: true));

      await callRepository.makeOutboundCall(
        toNumber: event.toNumber,
        fromNumber: event.fromNumber,
        context: event.context,
      );

      emit(state.copyWith(isMakingCall: false));
    } catch (e) {
      emit(state.copyWith(
        isMakingCall: false,
        failure: e as Failure,
      ));
    }
  }

  Future<void> _onAddCallNote(
      AddCallNote event, Emitter<CallState> emit) async {
    try {
      emit(state.copyWith(isAddingNote: true));

      final note = await callRepository.addCallNote(
        callId: event.callId,
        note: event.note,
      );

      emit(state.copyWith(
        isAddingNote: false,
        callNotes: [...state.callNotes, note],
      ));
    } catch (e) {
      emit(state.copyWith(
        isAddingNote: false,
        failure: e as Failure,
      ));
    }
  }

  Future<void> _onUpdateCallNote(
      UpdateCallNote event, Emitter<CallState> emit) async {
    try {
      await callRepository.updateCallNote(event.note);

      final updatedNotes = state.callNotes.map((note) =>
      note.id == event.note.id ? event.note : note).toList();

      emit(state.copyWith(callNotes: updatedNotes));
    } catch (e) {
      emit(state.copyWith(failure: e as Failure));
    }
  }

  Future<void> _onDeleteCallNote(
      DeleteCallNote event, Emitter<CallState> emit) async {
    try {
      await callRepository.deleteCallNote(event.noteId);

      final updatedNotes = state.callNotes
          .where((note) => note.id != event.noteId)
          .toList();

      emit(state.copyWith(callNotes: updatedNotes));
    } catch (e) {
      emit(state.copyWith(failure: e as Failure));
    }
  }

  Future<void> _onDownloadRecording(
      DownloadRecording event, Emitter<CallState> emit) async {
    try {
      emit(state.copyWith(isDownloadingRecording: true));

      await callRepository.downloadRecording(event.callId);

      emit(state.copyWith(isDownloadingRecording: false));
    } catch (e) {
      emit(state.copyWith(
        isDownloadingRecording: false,
        failure: e as Failure,
      ));
    }
  }

  Future<void> _onEscalateCall(
      EscalateCall event, Emitter<CallState> emit) async {
    try {
      await callRepository.escalateCall(
        callId: event.callId,
        agentId: event.agentId,
      );

      // Optionally reload call detail to get updated status
      if (state.currentCall != null) {
        add(LoadCallDetail(callId: event.callId));
      }
    } catch (e) {
      emit(state.copyWith(failure: e as Failure));
    }
  }

  void _onUpdateCallFilter(
      UpdateCallFilter event, Emitter<CallState> emit) {
    emit(state.copyWith(filter: event.filter));
  }

  Future<void> _onRefreshCalls(
      RefreshCalls event, Emitter<CallState> emit) async {
    add(LoadCalls(filter: state.filter));
  }

  void _onResetCallState(ResetCallState event, Emitter<CallState> emit) {
    emit(CallState(filter: state.filter));
  }
}