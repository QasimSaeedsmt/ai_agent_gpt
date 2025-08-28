import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

enum ActivityType {
  call,
  message,
  leadCreated,
  leadConverted,
  noteAdded,
  callRecording,
  agentAssigned,
  followUpScheduled,
}

@immutable
class RecentActivity extends Equatable {
  final String id;
  final ActivityType type;
  final String title;
  final String description;
  final DateTime timestamp;
  final String? userId;
  final String? userName;
  final String? userAvatar;
  final String? relatedId;
  final Map<String, dynamic>? metadata;

  const RecentActivity({
    required this.id,
    required this.type,
    required this.title,
    required this.description,
    required this.timestamp,
    this.userId,
    this.userName,
    this.userAvatar,
    this.relatedId,
    this.metadata,
  });

  factory RecentActivity.initial() {
    return RecentActivity(
      id: '',
      type: ActivityType.call,
      title: '',
      description: '',
      timestamp: DateTime.now(),
    );
  }

  RecentActivity copyWith({
    String? id,
    ActivityType? type,
    String? title,
    String? description,
    DateTime? timestamp,
    String? userId,
    String? userName,
    String? userAvatar,
    String? relatedId,
    Map<String, dynamic>? metadata,
  }) {
    return RecentActivity(
      id: id ?? this.id,
      type: type ?? this.type,
      title: title ?? this.title,
      description: description ?? this.description,
      timestamp: timestamp ?? this.timestamp,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      userAvatar: userAvatar ?? this.userAvatar,
      relatedId: relatedId ?? this.relatedId,
      metadata: metadata ?? this.metadata,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type.name,
      'title': title,
      'description': description,
      'timestamp': timestamp.toIso8601String(),
      'userId': userId,
      'userName': userName,
      'userAvatar': userAvatar,
      'relatedId': relatedId,
      'metadata': metadata,
    };
  }

  factory RecentActivity.fromJson(Map<String, dynamic> json) {
    return RecentActivity(
      id: json['id'] as String,
      type: ActivityType.values.firstWhere(
            (e) => e.name == json['type'],
        orElse: () => ActivityType.call,
      ),
      title: json['title'] as String,
      description: json['description'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      userId: json['userId'] as String?,
      userName: json['userName'] as String?,
      userAvatar: json['userAvatar'] as String?,
      relatedId: json['relatedId'] as String?,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );
  }

  String get iconPath {
    switch (type) {
      case ActivityType.call:
        return 'assets/icons/call.png';
      case ActivityType.message:
        return 'assets/icons/message.png';
      case ActivityType.leadCreated:
        return 'assets/icons/lead_created.png';
      case ActivityType.leadConverted:
        return 'assets/icons/lead_converted.png';
      case ActivityType.noteAdded:
        return 'assets/icons/note.png';
      case ActivityType.callRecording:
        return 'assets/icons/recording.png';
      case ActivityType.agentAssigned:
        return 'assets/icons/agent.png';
      case ActivityType.followUpScheduled:
        return 'assets/icons/calendar.png';
    }
  }

  @override
  List<Object?> get props => [
    id,
    type,
    title,
    description,
    timestamp,
    userId,
    userName,
    userAvatar,
    relatedId,
    metadata,
  ];
}