import 'package:equatable/equatable.dart';
import 'call.dart';

class CallFilter extends Equatable {
  final CallStatus? status;
  final CallDirection? direction;
  final DateTime? startDate;
  final DateTime? endDate;
  final String? agentId;
  final int page;
  final int limit;

  const CallFilter({
    this.status,
    this.direction,
    this.startDate,
    this.endDate,
    this.agentId,
    this.page = 1,
    this.limit = 20,
  });

  CallFilter copyWith({
    CallStatus? status,
    CallDirection? direction,
    DateTime? startDate,
    DateTime? endDate,
    String? agentId,
    int? page,
    int? limit,
  }) {
    return CallFilter(
      status: status ?? this.status,
      direction: direction ?? this.direction,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      agentId: agentId ?? this.agentId,
      page: page ?? this.page,
      limit: limit ?? this.limit,
    );
  }

  @override
  List<Object?> get props => [
    status,
    direction,
    startDate,
    endDate,
    agentId,
    page,
    limit,
  ];
}