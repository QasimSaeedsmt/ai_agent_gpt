import 'package:equatable/equatable.dart';
import 'conversation.dart';

class ConversationFilter extends Equatable {
  final ConversationStatus? status;
  final String? assignedAgentId;
  final String? searchTerm;
  final DateTime? startDate;
  final DateTime? endDate;
  final bool? hasUnreadMessages;
  final int page;
  final int limit;

  const ConversationFilter({
    this.status,
    this.assignedAgentId,
    this.searchTerm,
    this.startDate,
    this.endDate,
    this.hasUnreadMessages,
    this.page = 1,
    this.limit = 20,
  });

  ConversationFilter copyWith({
    ConversationStatus? status,
    String? assignedAgentId,
    String? searchTerm,
    DateTime? startDate,
    DateTime? endDate,
    bool? hasUnreadMessages,
    int? page,
    int? limit,
  }) {
    return ConversationFilter(
      status: status ?? this.status,
      assignedAgentId: assignedAgentId ?? this.assignedAgentId,
      searchTerm: searchTerm ?? this.searchTerm,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      hasUnreadMessages: hasUnreadMessages ?? this.hasUnreadMessages,
      page: page ?? this.page,
      limit: limit ?? this.limit,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (status != null) 'status': status?.name,
      if (assignedAgentId != null) 'assignedAgentId': assignedAgentId,
      if (searchTerm != null) 'searchTerm': searchTerm,
      if (startDate != null) 'startDate': startDate?.toIso8601String(),
      if (endDate != null) 'endDate': endDate?.toIso8601String(),
      if (hasUnreadMessages != null) 'hasUnreadMessages': hasUnreadMessages,
      'page': page,
      'limit': limit,
    };
  }

  @override
  List<Object?> get props => [
    status,
    assignedAgentId,
    searchTerm,
    startDate,
    endDate,
    hasUnreadMessages,
    page,
    limit,
  ];
}