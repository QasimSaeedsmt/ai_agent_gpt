import 'package:flutter/material.dart';

import '../models/dashboard_stats.dart';
import '../models/notification_type.dart';
import '../models/recent_activity.dart';
import '../repositories/dashboard_repositories.dart';


class DashboardService {
  final DashboardRepository repository;

  DashboardService({required this.repository});

  Future<DashboardStats> getDashboardStats({
    required String tenantId,
    DateTimeRange? dateRange,
  }) async {
    return await repository.getDashboardStats(
      tenantId: tenantId,
      dateRange: dateRange,
    );
  }

  Future<List<RecentActivity>> getRecentActivities({
    required String tenantId,
    int limit = 20,
    int offset = 0,
    ActivityType? activityType,
    DateTimeRange? dateRange,
    String? userId,
  }) async {
    return await repository.getRecentActivities(
      tenantId: tenantId,
      limit: limit,
      offset: offset,
      activityType: activityType,
      dateRange: dateRange,
      userId: userId,
    );
  }

  Future<List<Notification>> getNotifications({
    required String tenantId,
    required String userId,
    bool unreadOnly = false,
    int limit = 50,
    int offset = 0,
    NotificationType? notificationType,
    NotificationPriority? priority,
  }) async {
    return await repository.getNotifications(
      tenantId: tenantId,
      userId: userId,
      unreadOnly: unreadOnly,
      limit: limit,
      offset: offset,
      notificationType: notificationType,
      priority: priority,
    );
  }

  Future<void> markNotificationAsRead({
    required String notificationId,
    required String tenantId,
    required String userId,
  }) async {
    await repository.markNotificationAsRead(
      notificationId: notificationId,
      tenantId: tenantId,
      userId: userId,
    );
  }

  Future<void> markAllNotificationsAsRead({
    required String tenantId,
    required String userId,
  }) async {
    await repository.markAllNotificationsAsRead(
      tenantId: tenantId,
      userId: userId,
    );
  }

  Future<void> deleteNotification({
    required String notificationId,
    required String tenantId,
    required String userId,
  }) async {
    await repository.deleteNotification(
      notificationId: notificationId,
      tenantId: tenantId,
      userId: userId,
    );
  }

  Future<int> getUnreadNotificationCount({
    required String tenantId,
    required String userId,
  }) async {
    return await repository.getUnreadNotificationCount(
      tenantId: tenantId,
      userId: userId,
    );
  }

  Future<Map<String, dynamic>> getPerformanceMetrics({
    required String tenantId,
    required DateTimeRange dateRange,
    String? agentId,
  }) async {
    return await repository.getPerformanceMetrics(
      tenantId: tenantId,
      dateRange: dateRange,
      agentId: agentId,
    );
  }

  Future<List<Map<String, dynamic>>> getAgentLeaderboard({
    required String tenantId,
    required DateTimeRange dateRange,
    int limit = 10,
  }) async {
    return await repository.getAgentLeaderboard(
      tenantId: tenantId,
      dateRange: dateRange,
      limit: limit,
    );
  }
}