import 'package:equatable/equatable.dart';

class DashboardStats extends Equatable {
  final int totalCalls;
  final int missedCalls;
  final int completedCalls;
  final int totalMessages;
  final int unreadMessages;
  final int totalLeads;
  final int newLeads;
  final int convertedLeads;
  final double callConversionRate;
  final double messageConversionRate;
  final double overallConversionRate;
  final int activeAgents;
  final int availableAgents;

  const DashboardStats({
    required this.totalCalls,
    required this.missedCalls,
    required this.completedCalls,
    required this.totalMessages,
    required this.unreadMessages,
    required this.totalLeads,
    required this.newLeads,
    required this.convertedLeads,
    required this.callConversionRate,
    required this.messageConversionRate,
    required this.overallConversionRate,
    required this.activeAgents,
    required this.availableAgents,
  });

  factory DashboardStats.initial() {
    return const DashboardStats(
      totalCalls: 0,
      missedCalls: 0,
      completedCalls: 0,
      totalMessages: 0,
      unreadMessages: 0,
      totalLeads: 0,
      newLeads: 0,
      convertedLeads: 0,
      callConversionRate: 0.0,
      messageConversionRate: 0.0,
      overallConversionRate: 0.0,
      activeAgents: 0,
      availableAgents: 0,
    );
  }

  DashboardStats copyWith({
    int? totalCalls,
    int? missedCalls,
    int? completedCalls,
    int? totalMessages,
    int? unreadMessages,
    int? totalLeads,
    int? newLeads,
    int? convertedLeads,
    double? callConversionRate,
    double? messageConversionRate,
    double? overallConversionRate,
    int? activeAgents,
    int? availableAgents,
  }) {
    return DashboardStats(
      totalCalls: totalCalls ?? this.totalCalls,
      missedCalls: missedCalls ?? this.missedCalls,
      completedCalls: completedCalls ?? this.completedCalls,
      totalMessages: totalMessages ?? this.totalMessages,
      unreadMessages: unreadMessages ?? this.unreadMessages,
      totalLeads: totalLeads ?? this.totalLeads,
      newLeads: newLeads ?? this.newLeads,
      convertedLeads: convertedLeads ?? this.convertedLeads,
      callConversionRate: callConversionRate ?? this.callConversionRate,
      messageConversionRate: messageConversionRate ?? this.messageConversionRate,
      overallConversionRate: overallConversionRate ?? this.overallConversionRate,
      activeAgents: activeAgents ?? this.activeAgents,
      availableAgents: availableAgents ?? this.availableAgents,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalCalls': totalCalls,
      'missedCalls': missedCalls,
      'completedCalls': completedCalls,
      'totalMessages': totalMessages,
      'unreadMessages': unreadMessages,
      'totalLeads': totalLeads,
      'newLeads': newLeads,
      'convertedLeads': convertedLeads,
      'callConversionRate': callConversionRate,
      'messageConversionRate': messageConversionRate,
      'overallConversionRate': overallConversionRate,
      'activeAgents': activeAgents,
      'availableAgents': availableAgents,
    };
  }

  factory DashboardStats.fromJson(Map<String, dynamic> json) {
    return DashboardStats(
      totalCalls: json['totalCalls'] as int,
      missedCalls: json['missedCalls'] as int,
      completedCalls: json['completedCalls'] as int,
      totalMessages: json['totalMessages'] as int,
      unreadMessages: json['unreadMessages'] as int,
      totalLeads: json['totalLeads'] as int,
      newLeads: json['newLeads'] as int,
      convertedLeads: json['convertedLeads'] as int,
      callConversionRate: (json['callConversionRate'] as num).toDouble(),
      messageConversionRate: (json['messageConversionRate'] as num).toDouble(),
      overallConversionRate: (json['overallConversionRate'] as num).toDouble(),
      activeAgents: json['activeAgents'] as int,
      availableAgents: json['availableAgents'] as int,
    );
  }

  @override
  List<Object> get props => [
    totalCalls,
    missedCalls,
    completedCalls,
    totalMessages,
    unreadMessages,
    totalLeads,
    newLeads,
    convertedLeads,
    callConversionRate,
    messageConversionRate,
    overallConversionRate,
    activeAgents,
    availableAgents,
  ];
}