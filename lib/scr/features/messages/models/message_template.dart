import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'message_template.g.dart';

enum TemplateCategory {
  @JsonValue('greeting')
  greeting,
  @JsonValue('follow_up')
  followUp,
  @JsonValue('closing')
  closing,
  @JsonValue('information')
  information,
  @JsonValue('promotional')
  promotional,
  @JsonValue('custom')
  custom
}

@JsonSerializable(explicitToJson: true)
class MessageTemplate extends Equatable {
  final String id;
  final String tenantId;
  final String name;
  final String content;
  final TemplateCategory category;
  final List<String> triggers;
  final Map<String, dynamic>? variables;
  final bool isActive;
  final String? description;
  final DateTime createdAt;
  final DateTime updatedAt;

  const MessageTemplate({
    required this.id,
    required this.tenantId,
    required this.name,
    required this.content,
    required this.category,
    required this.triggers,
    this.variables,
    required this.isActive,
    this.description,
    required this.createdAt,
    required this.updatedAt,
  });

  factory MessageTemplate.fromJson(Map<String, dynamic> json) =>
      _$MessageTemplateFromJson(json);

  Map<String, dynamic> toJson() => _$MessageTemplateToJson(this);

  MessageTemplate copyWith({
    String? id,
    String? tenantId,
    String? name,
    String? content,
    TemplateCategory? category,
    List<String>? triggers,
    Map<String, dynamic>? variables,
    bool? isActive,
    String? description,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return MessageTemplate(
      id: id ?? this.id,
      tenantId: tenantId ?? this.tenantId,
      name: name ?? this.name,
      content: content ?? this.content,
      category: category ?? this.category,
      triggers: triggers ?? this.triggers,
      variables: variables ?? this.variables,
      isActive: isActive ?? this.isActive,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    tenantId,
    name,
    content,
    category,
    triggers,
    variables,
    isActive,
    description,
    createdAt,
    updatedAt,
  ];
}