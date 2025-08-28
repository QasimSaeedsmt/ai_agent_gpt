import 'package:equatable/equatable.dart';
import '../models/message.dart';
import '../models/conversation.dart';
import '../models/message_template.dart';
import '../models/conversation_filter.dart';

abstract class MessageEvent extends Equatable {
  const MessageEvent();

  @override
  List<Object> get props => [];
}

class LoadConversations extends MessageEvent {
  final ConversationFilter filter;

  const LoadConversations({required this.filter});

  @override
  List<Object> get props => [filter];
}

class LoadMoreConversations extends MessageEvent {
  final ConversationFilter filter;

  const LoadMoreConversations({required this.filter});

  @override
  List<Object> get props => [filter];
}

class LoadMessages extends MessageEvent {
  final String conversationId;
  final int page;
  final int limit;

  const LoadMessages({
    required this.conversationId,
    this.page = 1,
    this.limit = 50,
  });

  @override
  List<Object> get props => [conversationId, page, limit];
}

class SendMessage extends MessageEvent {
  final String conversationId;
  final String content;
  final MessageType type;
  final List<String>? mediaUrls;
  final Map<String, dynamic>? metadata;

  const SendMessage({
    required this.conversationId,
    required this.content,
    required this.type,
    this.mediaUrls,
    this.metadata,
  });

  @override
  List<Object> get props => [
    conversationId,
    content,
    type,
    if (mediaUrls != null) mediaUrls!,
    if (metadata != null) metadata!,
  ];
}

class UpdateMessageStatus extends MessageEvent {
  final String messageId;
  final MessageStatus status;

  const UpdateMessageStatus({
    required this.messageId,
    required this.status,
  });

  @override
  List<Object> get props => [messageId, status];
}

class MarkMessagesAsRead extends MessageEvent {
  final String conversationId;
  final List<String> messageIds;

  const MarkMessagesAsRead({
    required this.conversationId,
    required this.messageIds,
  });

  @override
  List<Object> get props => [conversationId, ...messageIds];
}

class CreateConversation extends MessageEvent {
  final String contactId;
  final String phoneNumber;
  final String? assignedAgentId;
  final String? subject;

  const CreateConversation({
    required this.contactId,
    required this.phoneNumber,
    this.assignedAgentId,
    this.subject,
  });

  @override
  List<Object> get props => [
    contactId,
    phoneNumber,
    if (assignedAgentId != null) assignedAgentId!,
    if (subject != null) subject!,
  ];
}

class UpdateConversation extends MessageEvent {
  final Conversation conversation;

  const UpdateConversation({required this.conversation});

  @override
  List<Object> get props => [conversation];
}

class LoadMessageTemplates extends MessageEvent {
  final String category;

  const LoadMessageTemplates({this.category = ''});

  @override
  List<Object> get props => [category];
}

class CreateMessageTemplate extends MessageEvent {
  final MessageTemplate template;

  const CreateMessageTemplate({required this.template});

  @override
  List<Object> get props => [template];
}

class UpdateMessageTemplate extends MessageEvent {
  final MessageTemplate template;

  const UpdateMessageTemplate({required this.template});

  @override
  List<Object> get props => [template];
}

class DeleteMessageTemplate extends MessageEvent {
  final String templateId;

  const DeleteMessageTemplate({required this.templateId});

  @override
  List<Object> get props => [templateId];
}

class MessageReceived extends MessageEvent {
  final Message message;

  const MessageReceived({required this.message});

  @override
  List<Object> get props => [message];
}

class ConversationUpdated extends MessageEvent {
  final Conversation conversation;

  const ConversationUpdated({required this.conversation});

  @override
  List<Object> get props => [conversation];
}

class ResetMessageState extends MessageEvent {}