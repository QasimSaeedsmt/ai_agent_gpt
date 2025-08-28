import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'call_recording.g.dart';

@JsonSerializable(explicitToJson: true)
class CallRecording extends Equatable {
  final String id;
  final String callId;
  final String tenantId;
  final String recordingUrl;
  final String? transcription;
  final String? audioFormat;
  final int fileSize;
  final int duration;
  final DateTime createdAt;

  const CallRecording({
    required this.id,
    required this.callId,
    required this.tenantId,
    required this.recordingUrl,
    this.transcription,
    this.audioFormat,
    required this.fileSize,
    required this.duration,
    required this.createdAt,
  });

  factory CallRecording.fromJson(Map<String, dynamic> json) => _$CallRecordingFromJson(json);

  Map<String, dynamic> toJson() => _$CallRecordingToJson(this);

  @override
  List<Object?> get props => [
    id,
    callId,
    tenantId,
    recordingUrl,
    transcription,
    audioFormat,
    fileSize,
    duration,
    createdAt,
  ];
}