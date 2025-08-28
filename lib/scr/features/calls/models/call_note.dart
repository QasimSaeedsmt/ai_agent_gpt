import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'call_note.g.dart';

@JsonSerializable(explicitToJson: true)
class CallNote extends Equatable {
  final String id;
  final String callId;
  final String tenantId;
  final String agentId;
  final String note;
  final DateTime createdAt;
  final DateTime updatedAt;

  const CallNote({
    required this.id,
    required this.callId,
    required this.tenantId,
    required this.agentId,
    required this.note,
    required this.createdAt,
    required this.updatedAt,
  });

  factory CallNote.fromJson(Map<String, dynamic> json) => _$CallNoteFromJson(json);

  Map<String, dynamic> toJson() => _$CallNoteToJson(this);

  @override
  List<Object?> get props => [
    id,
    callId,
    tenantId,
    agentId,
    note,
    createdAt,
    updatedAt,
  ];
}