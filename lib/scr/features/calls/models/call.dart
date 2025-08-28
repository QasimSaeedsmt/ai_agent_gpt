import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'call.g.dart';

enum CallStatus {
  @JsonValue('initiated')
  initiated,
  @JsonValue('ringing')
  ringing,
  @JsonValue('in-progress')
  inProgress,
  @JsonValue('completed')
  completed,
  @JsonValue('failed')
  failed,
  @JsonValue('busy')
  busy,
  @JsonValue('no-answer')
  noAnswer,
  @JsonValue('canceled')
  canceled
}

enum CallDirection {
  @JsonValue('inbound')
  inbound,
  @JsonValue('outbound')
  outbound
}

@JsonSerializable(explicitToJson: true)
class Call extends Equatable {
  final String id;
  final String tenantId;
  final String? agentId;
  final String fromNumber;
  final String toNumber;
  final CallDirection direction;
  final CallStatus status;
  final DateTime startTime;
  final DateTime? endTime;
  final int? duration;
  final String? recordingUrl;
  final String? transcription;
  final String? aiAnalysis;
  final double? sentimentScore;
  final Map<String, dynamic>? metadata;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Call({
    required this.id,
    required this.tenantId,
    this.agentId,
    required this.fromNumber,
    required this.toNumber,
    required this.direction,
    required this.status,
    required this.startTime,
    this.endTime,
    this.duration,
    this.recordingUrl,
    this.transcription,
    this.aiAnalysis,
    this.sentimentScore,
    this.metadata,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Call.fromJson(Map<String, dynamic> json) => _$CallFromJson(json);

  Map<String, dynamic> toJson() => _$CallToJson(this);

  @override
  List<Object?> get props => [
    id,
    tenantId,
    agentId,
    fromNumber,
    toNumber,
    direction,
    status,
    startTime,
    endTime,
    duration,
    recordingUrl,
    transcription,
    aiAnalysis,
    sentimentScore,
    metadata,
    createdAt,
    updatedAt,
  ];

  Call copyWith({
    String? id,
    String? tenantId,
    String? agentId,
    String? fromNumber,
    String? toNumber,
    CallDirection? direction,
    CallStatus? status,
    DateTime? startTime,
    DateTime? endTime,
    int? duration,
    String? recordingUrl,
    String? transcription,
    String? aiAnalysis,
    double? sentimentScore,
    Map<String, dynamic>? metadata,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Call(
      id: id ?? this.id,
      tenantId: tenantId ?? this.tenantId,
      agentId: agentId ?? this.agentId,
      fromNumber: fromNumber ?? this.fromNumber,
      toNumber: toNumber ?? this.toNumber,
      direction: direction ?? this.direction,
      status: status ?? this.status,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      duration: duration ?? this.duration,
      recordingUrl: recordingUrl ?? this.recordingUrl,
      transcription: transcription ?? this.transcription,
      aiAnalysis: aiAnalysis ?? this.aiAnalysis,
      sentimentScore: sentimentScore ?? this.sentimentScore,
      metadata: metadata ?? this.metadata,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}