import 'package:flutter/material.dart';

import '../models/dashboard_stats.dart';
import '../models/notification_type.dart';
import '../models/recent_activity.dart';

abstract class DashboardRepository {
  Future<DashboardStats> getDashboardStats({
    required String tenantId,
    DateTimeRange? dateRange,
  });

  Future<List<RecentActivity>> getRecentActivities({
    required String tenantId,
    int limit,
    int offset,
    ActivityType? activityType,
    DateTimeRange? dateRange,
    String? userId,
  });

  Future<List<Notification>> getNotifications({
    required String tenantId,
    required String userId,
    bool unreadOnly,
    int limit,
    int offset,
    NotificationType? notificationType,
    NotificationPriority? priority,
  });

  Future<void> markNotificationAsRead({
    required String notificationId,
    required String tenantId,
    required String userId,
  });

  Future<void> markAllNotificationsAsRead({
    required String tenantId,
    required String userId,
  });

  Future<void> deleteNotification({
    required String notificationId,
    required String tenantId,
    required String userId,
  });

  Future<int> getUnreadNotificationCount({
    required String tenantId,
    required String userId,
  });

  Future<Map<String, dynamic>> getPerformanceMetrics({
    required String tenantId,
    required DateTimeRange dateRange,
    String? agentId,
  });

  Future<List<Map<String, dynamic>>> getAgentLeaderboard({
    required String tenantId,
    required DateTimeRange dateRange,
    int limit,
  });
}