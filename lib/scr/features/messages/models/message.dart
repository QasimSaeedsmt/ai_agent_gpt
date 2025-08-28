import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'message.g.dart';

enum MessageType {
  @JsonValue('inbound')
  inbound,
  @JsonValue('outbound')
  outbound,
  @JsonValue('system')
  system
}

enum MessageStatus {
  @JsonValue('sent')
  sent,
  @JsonValue('delivered')
  delivered,
  @JsonValue('read')
  read,
  @JsonValue('failed')
  failed,
  @JsonValue('pending')
  pending
}

@JsonSerializable(explicitToJson: true)
class Message extends Equatable {
  final String id;
  final String conversationId;
  final String tenantId;
  final String? userId;
  final MessageType type;
  final MessageStatus status;
  final String content;
  final Map<String, dynamic>? metadata;
  final List<String>? mediaUrls;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deliveredAt;
  final DateTime? readAt;

  const Message({
    required this.id,
    required this.conversationId,
    required this.tenantId,
    this.userId,
    required this.type,
    required this.status,
    required this.content,
    this.metadata,
    this.mediaUrls,
    required this.createdAt,
    required this.updatedAt,
    this.deliveredAt,
    this.readAt,
  });

  factory Message.fromJson(Map<String, dynamic> json) => _$MessageFromJson(json);

  Map<String, dynamic> toJson() => _$MessageToJson(this);

  Message copyWith({
    String? id,
    String? conversationId,
    String? tenantId,
    String? userId,
    MessageType? type,
    MessageStatus? status,
    String? content,
    Map<String, dynamic>? metadata,
    List<String>? mediaUrls,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deliveredAt,
    DateTime? readAt,
  }) {
    return Message(
      id: id ?? this.id,
      conversationId: conversationId ?? this.conversationId,
      tenantId: tenantId ?? this.tenantId,
      userId: userId ?? this.userId,
      type: type ?? this.type,
      status: status ?? this.status,
      content: content ?? this.content,
      metadata: metadata ?? this.metadata,
      mediaUrls: mediaUrls ?? this.mediaUrls,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deliveredAt: deliveredAt ?? this.deliveredAt,
      readAt: readAt ?? this.readAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    conversationId,
    tenantId,
    userId,
    type,
    status,
    content,
    metadata,
    mediaUrls,
    createdAt,
    updatedAt,
    deliveredAt,
    readAt,
  ];
}