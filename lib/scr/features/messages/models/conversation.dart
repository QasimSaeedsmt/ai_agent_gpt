import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'message.dart';

part 'conversation.g.dart';

enum ConversationStatus {
  @JsonValue('active')
  active,
  @JsonValue('resolved')
  resolved,
  @JsonValue('archived')
  archived
}

@JsonSerializable(explicitToJson: true)
class Conversation extends Equatable {
  final String id;
  final String tenantId;
  final String contactId;
  final String? assignedAgentId;
  final String phoneNumber;
  final ConversationStatus status;
  final String? subject;
  final Map<String, dynamic>? metadata;
  final DateTime lastMessageAt;
  final int unreadMessageCount;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Conversation({
    required this.id,
    required this.tenantId,
    required this.contactId,
    this.assignedAgentId,
    required this.phoneNumber,
    required this.status,
    this.subject,
    this.metadata,
    required this.lastMessageAt,
    required this.unreadMessageCount,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Conversation.fromJson(Map<String, dynamic> json) =>
      _$ConversationFromJson(json);

  Map<String, dynamic> toJson() => _$ConversationToJson(this);

  Conversation copyWith({
    String? id,
    String? tenantId,
    String? contactId,
    String? assignedAgentId,
    String? phoneNumber,
    ConversationStatus? status,
    String? subject,
    Map<String, dynamic>? metadata,
    DateTime? lastMessageAt,
    int? unreadMessageCount,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Conversation(
      id: id ?? this.id,
      tenantId: tenantId ?? this.tenantId,
      contactId: contactId ?? this.contactId,
      assignedAgentId: assignedAgentId ?? this.assignedAgentId,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      status: status ?? this.status,
      subject: subject ?? this.subject,
      metadata: metadata ?? this.metadata,
      lastMessageAt: lastMessageAt ?? this.lastMessageAt,
      unreadMessageCount: unreadMessageCount ?? this.unreadMessageCount,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    tenantId,
    contactId,
    assignedAgentId,
    phoneNumber,
    status,
    subject,
    metadata,
    lastMessageAt,
    unreadMessageCount,
    createdAt,
    updatedAt,
  ];
}