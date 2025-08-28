part of 'dashboard_bloc.dart';

@immutable
abstract class DashboardEvent extends Equatable {
  const DashboardEvent();

  @override
  List<Object> get props => [];
}

class LoadDashboardStats extends DashboardEvent {
  final String tenantId;
  final DateTimeRange? dateRange;

  const LoadDashboardStats({required this.tenantId, this.dateRange});

  @override
  List<Object> get props => [tenantId, dateRange ?? DateTimeRange(start: DateTime.now(), end: DateTime.now())];
}

class LoadRecentActivities extends DashboardEvent {
  final String tenantId;
  final int limit;
  final int offset;

  const LoadRecentActivities({
    required this.tenantId,
    this.limit = 20,
    this.offset = 0,
  });

  @override
  List<Object> get props => [tenantId, limit, offset];
}

class LoadNotifications extends DashboardEvent {
  final String tenantId;
  final String userId;
  final bool unreadOnly;
  final int limit;
  final int offset;

  const LoadNotifications({
    required this.tenantId,
    required this.userId,
    this.unreadOnly = false,
    this.limit = 50,
    this.offset = 0,
  });

  @override
  List<Object> get props => [tenantId, userId, unreadOnly, limit, offset];
}

class MarkNotificationAsRead extends DashboardEvent {
  final String notificationId;
  final String tenantId;
  final String userId;

  const MarkNotificationAsRead({
    required this.notificationId,
    required this.tenantId,
    required this.userId,
  });

  @override
  List<Object> get props => [notificationId, tenantId, userId];
}

class MarkAllNotificationsAsRead extends DashboardEvent {
  final String tenantId;
  final String userId;

  const MarkAllNotificationsAsRead({
    required this.tenantId,
    required this.userId,
  });

  @override
  List<Object> get props => [tenantId, userId];
}

class DeleteNotification extends DashboardEvent {
  final String notificationId;
  final String tenantId;
  final String userId;

  const DeleteNotification({
    required this.notificationId,
    required this.tenantId,
    required this.userId,
  });

  @override
  List<Object> get props => [notificationId, tenantId, userId];
}

class RefreshDashboard extends DashboardEvent {
  final String tenantId;
  final String userId;

  const RefreshDashboard({
    required this.tenantId,
    required this.userId,
  });

  @override
  List<Object> get props => [tenantId, userId];
}

class FilterActivities extends DashboardEvent {
  final String tenantId;
  final ActivityType? activityType;
  final DateTimeRange? dateRange;
  final String? userId;

  const FilterActivities({
    required this.tenantId,
    this.activityType,
    this.dateRange,
    this.userId,
  });

  @override
  List<Object> get props => [tenantId, activityType ?? ActivityType.call, dateRange ?? DateTimeRange(start: DateTime.now(), end: DateTime.now()), userId ?? ''];
}

class FilterNotifications extends DashboardEvent {
  final String tenantId;
  final String userId;
  final NotificationType? notificationType;
  final NotificationPriority? priority;
  final bool? unreadOnly;

  const FilterNotifications({
    required this.tenantId,
    required this.userId,
    this.notificationType,
    this.priority,
    this.unreadOnly,
  });

  @override
  List<Object> get props => [tenantId, userId, notificationType ?? NotificationType.info, priority ?? NotificationPriority.low, unreadOnly ?? false];
}