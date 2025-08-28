import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

enum NotificationType {
  info,
  warning,
  error,
  success,
  call,
  message,
  lead,
  system,
  billing,
}

enum NotificationPriority {
  low,
  medium,
  high,
  critical,
}

@immutable
class NotificationModel extends Equatable {
  final String id;
  final NotificationType type;
  final NotificationPriority priority;
  final String title;
  final String message;
  final DateTime createdAt;
  final bool isRead;
  final String? actionUrl;
  final Map<String, dynamic>? metadata;
  final String? tenantId;
  final String? userId;

  const NotificationModel({
    required this.id,
    required this.type,
    required this.priority,
    required this.title,
    required this.message,
    required this.createdAt,
    required this.isRead,
    this.actionUrl,
    this.metadata,
    this.tenantId,
    this.userId,
  });

  factory NotificationModel.initial() {
    return NotificationModel(
      id: '',
      type: NotificationType.info,
      priority: NotificationPriority.low,
      title: '',
      message: '',
      createdAt: DateTime.now(),
      isRead: false,
    );
  }

  NotificationModel copyWith({
    String? id,
    NotificationType? type,
    NotificationPriority? priority,
    String? title,
    String? message,
    DateTime? createdAt,
    bool? isRead,
    String? actionUrl,
    Map<String, dynamic>? metadata,
    String? tenantId,
    String? userId,
  }) {
    return NotificationModel(
      id: id ?? this.id,
      type: type ?? this.type,
      priority: priority ?? this.priority,
      title: title ?? this.title,
      message: message ?? this.message,
      createdAt: createdAt ?? this.createdAt,
      isRead: isRead ?? this.isRead,
      actionUrl: actionUrl ?? this.actionUrl,
      metadata: metadata ?? this.metadata,
      tenantId: tenantId ?? this.tenantId,
      userId: userId ?? this.userId,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type.name,
      'priority': priority.name,
      'title': title,
      'message': message,
      'createdAt': createdAt.toIso8601String(),
      'isRead': isRead,
      'actionUrl': actionUrl,
      'metadata': metadata,
      'tenantId': tenantId,
      'userId': userId,
    };
  }

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id'] as String,
      type: NotificationType.values.firstWhere(
            (e) => e.name == json['type'],
        orElse: () => NotificationType.info,
      ),
      priority: NotificationPriority.values.firstWhere(
            (e) => e.name == json['priority'],
        orElse: () => NotificationPriority.low,
      ),
      title: json['title'] as String,
      message: json['message'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      isRead: json['isRead'] as bool,
      actionUrl: json['actionUrl'] as String?,
      metadata: json['metadata'] as Map<String, dynamic>?,
      tenantId: json['tenantId'] as String?,
      userId: json['userId'] as String?,
    );
  }

  String get iconPath {
    switch (type) {
      case NotificationType.info:
        return 'assets/icons/info.png';
      case NotificationType.warning:
        return 'assets/icons/warning.png';
      case NotificationType.error:
        return 'assets/icons/error.png';
      case NotificationType.success:
        return 'assets/icons/success.png';
      case NotificationType.call:
        return 'assets/icons/phone.png';
      case NotificationType.message:
        return 'assets/icons/message.png';
      case NotificationType.lead:
        return 'assets/icons/lead.png';
      case NotificationType.system:
        return 'assets/icons/system.png';
      case NotificationType.billing:
        return 'assets/icons/billing.png';
    }
  }

  String get priorityLabel {
    switch (priority) {
      case NotificationPriority.low:
        return 'Low';
      case NotificationPriority.medium:
        return 'Medium';
      case NotificationPriority.high:
        return 'High';
      case NotificationPriority.critical:
        return 'Critical';
    }
  }

  @override
  List<Object?> get props => [
    id,
    type,
    priority,
    title,
    message,
    createdAt,
    isRead,
    actionUrl,
    metadata,
    tenantId,
    userId,
  ];
}