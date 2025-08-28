import 'package:equatable/equatable.dart';
import '../models/message.dart';
import '../models/conversation.dart';
import '../models/message_template.dart';

class MessageState extends Equatable {
  final List<Conversation> conversations;
  final Map<String, List<Message>> messages;
  final List<MessageTemplate> templates;
  final bool isLoading;
  final bool isLoadingMore;
  final bool hasReachedMax;
  final String? error;
  final String? success;

  const MessageState({
    this.conversations = const [],
    this.messages = const {},
    this.templates = const [],
    this.isLoading = false,
    this.isLoadingMore = false,
    this.hasReachedMax = false,
    this.error,
    this.success,
  });

  MessageState copyWith({
    List<Conversation>? conversations,
    Map<String, List<Message>>? messages,
    List<MessageTemplate>? templates,
    bool? isLoading,
    bool? isLoadingMore,
    bool? hasReachedMax,
    String? error,
    String? success,
  }) {
    return MessageState(
      conversations: conversations ?? this.conversations,
      messages: messages ?? this.messages,
      templates: templates ?? this.templates,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      error: error,
      success: success,
    );
  }

  @override
  List<Object?> get props => [
    conversations,
    messages,
    templates,
    isLoading,
    isLoadingMore,
    hasReachedMax,
    error,
    success,
  ];
}