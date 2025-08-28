part of 'dashboard_bloc.dart';

enum DashboardStatus {
  initial,
  loading,
  loaded,
  refreshing,
  error,
  partialError,
}

@immutable
class DashboardState extends Equatable {
  final DashboardStatus status;
  final DashboardStats stats;
  final List<RecentActivity> recentActivities;
  final List<NotificationModel> notifications;
  final String? errorMessage;
  final Map<String, String> partialErrors;
  final bool hasReachedMaxActivities;
  final bool hasReachedMaxNotifications;
  final ActivityType? currentActivityFilter;
  final NotificationType? currentNotificationFilter;

  const DashboardState({
    required this.status,
    required this.stats,
    required this.recentActivities,
    required this.notifications,
    this.errorMessage,
    required this.partialErrors,
    required this.hasReachedMaxActivities,
    required this.hasReachedMaxNotifications,
    this.currentActivityFilter,
    this.currentNotificationFilter,
  });

  factory DashboardState.initial() {
    return const DashboardState(
      status: DashboardStatus.initial,
      stats: DashboardStats(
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
      ),
      recentActivities: [],
      notifications: [],
      partialErrors: {},
      hasReachedMaxActivities: false,
      hasReachedMaxNotifications: false,
    );
  }

  DashboardState copyWith({
    DashboardStatus? status,
    DashboardStats? stats,
    List<RecentActivity>? recentActivities,
    List<Notification>? notifications,
    String? errorMessage,
    Map<String, String>? partialErrors,
    bool? hasReachedMaxActivities,
    bool? hasReachedMaxNotifications,
    ActivityType? currentActivityFilter,
    NotificationType? currentNotificationFilter,
  }) {
    return DashboardState(
      status: status ?? this.status,
      stats: stats ?? this.stats,
      recentActivities: recentActivities ?? this.recentActivities,
      notifications: notifications ?? this.notifications,
      errorMessage: errorMessage,
      partialErrors: partialErrors ?? this.partialErrors,
      hasReachedMaxActivities: hasReachedMaxActivities ?? this.hasReachedMaxActivities,
      hasReachedMaxNotifications: hasReachedMaxNotifications ?? this.hasReachedMaxNotifications,
      currentActivityFilter: currentActivityFilter ?? this.currentActivityFilter,
      currentNotificationFilter: currentNotificationFilter ?? this.currentNotificationFilter,
    );
  }

  int get unreadNotificationCount {
    return notifications.where((notification) => !notification.isRead).length;
  }

  List<RecentActivity> get filteredActivities {
    if (currentActivityFilter == null) {
      return recentActivities;
    }
    return recentActivities.where((activity) => activity.type == currentActivityFilter).toList();
  }

  List<NotificationModel> get filteredNotifications {
    return notifications.where((notification) {
      if (currentNotificationFilter != null && notification.type != currentNotificationFilter) {
        return false;
      }
      return true;
    }).toList();
  }

  @override
  List<Object?> get props => [
    status,
    stats,
    recentActivities,
    notifications,
    errorMessage,
    partialErrors,
    hasReachedMaxActivities,
    hasReachedMaxNotifications,
    currentActivityFilter,
    currentNotificationFilter,
  ];
}