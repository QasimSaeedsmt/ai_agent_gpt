import 'dart:convert';

import 'package:flutter/material.dart';

import '../../../core/constants/api_endpoints.dart';
import '../../../core/errors/app_exceptions.dart';
import '../../../core/network/api_client.dart';
import '../models/dashboard_stats.dart';
import '../models/recent_activity.dart';
import 'dashboard_repositories.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  final ApiClient apiClient;

  DashboardRepositoryImpl({required this.apiClient});

  @override
  Future<DashboardStats> getDashboardStats({
    required String tenantId,
    DateTimeRange? dateRange,
  }) async {
    try {
      final queryParams = <String, dynamic>{
        'tenantId': tenantId,
      };

      if (dateRange != null) {
        queryParams['startDate'] = dateRange.start.toIso8601String();
        queryParams['endDate'] = dateRange.end.toIso8601String();
      }

      final response = await apiClient.get(
        ApiEndpoints.dashboardStats,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        return DashboardStats.fromJson(response.data['data']);
      } else {
        throw ServerException(
          message: response.data['message'] ?? 'Failed to load dashboard stats',
          statusCode: response.statusCode,
        );
      }
    } on ServerException {
      rethrow;
    } catch (error) {
      throw AppException('Failed to fetch dashboard stats: $error');
    }
  }

  @override
  Future<List<RecentActivity>> getRecentActivities({
    required String tenantId,
    int limit = 20,
    int offset = 0,
    ActivityType? activityType,
    DateTimeRange? dateRange,
    String? userId,
  }) async {
    try {
      final queryParams = <String, dynamic>{
        'tenantId': tenantId,
        'limit': limit,
        'offset': offset,
      };

      if (activityType != null) {
        queryParams['activityType'] = activityType.name;
      }
      if (dateRange != null) {
        queryParams['startDate'] = dateRange.start.toIso8601String();
        queryParams['endDate'] = dateRange.end.toIso8601String();
      }
      if (userId != null) {
        queryParams['userId'] = userId;
      }

      final response = await apiClient.get(
        ApiEndpoints.recentActivities,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final List<dynamic> activitiesData = response.data['data'];
        return activitiesData
            .map((activityJson) => RecentActivity.fromJson(activityJson))
            .toList();
      } else {
        throw ServerException(
          message: response.data['message'] ?? 'Failed to load recent activities',
          statusCode: response.statusCode,
        );
      }
    } on ServerException {
      rethrow;
    } catch (error) {
      throw AppException('Failed to fetch recent activities: $error');
    }
  }

  @override
  Future<List<Notification>> getNotifications({
    required String tenantId,
    required String userId,
    bool unreadOnly = false,
    int limit = 50,
    int offset = 0,
    NotificationType? notificationType,
    NotificationPriority? priority,
  }) async {
    try {
      final queryParams = <String, dynamic>{
        'tenantId': tenantId,
        'userId': userId,
        'unreadOnly': unreadOnly,
        'limit': limit,
        'offset': offset,
      };

      if (notificationType != null) {
        queryParams['notificationType'] = notificationType.name;
      }
      if (priority != null) {
        queryParams['priority'] = priority.name;
      }

      final response = await apiClient.get(
        ApiEndpoints.notifications,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final List<dynamic> notificationsData = response.data['data'];
        return notificationsData
            .map((notificationJson) => Notification.fromJson(notificationJson))
            .toList();
      } else {
        throw ServerException(
          message: response.data['message'] ?? 'Failed to load notifications',
          statusCode: response.statusCode,
        );
      }
    } on ServerException {
      rethrow;
    } catch (error) {
      throw AppException('Failed to fetch notifications: $error');
    }
  }

  @override
  Future<void> markNotificationAsRead({
    required String notificationId,
    required String tenantId,
    required String userId,
  }) async {
    try {
      final response = await apiClient.patch(
        '${ApiEndpoints.notifications}/$notificationId/read',
        data: {
          'tenantId': tenantId,
          'userId': userId,
        },
      );

      if (response.statusCode != 200) {
        throw ServerException(
          message: response.data['message'] ?? 'Failed to mark notification as read',
          statusCode: response.statusCode,
        );
      }
    } on ServerException {
      rethrow;
    } catch (error) {
      throw AppException('Failed to mark notification as read: $error');
    }
  }

  @override
  Future<void> markAllNotificationsAsRead({
    required String tenantId,
    required String userId,
  }) async {
    try {
      final response = await apiClient.patch(
        ApiEndpoints.notifications,
        data: {
          'tenantId': tenantId,
          'userId': userId,
          'markAllRead': true,
        },
      );

      if (response.statusCode != 200) {
        throw ServerException(
          message: response.data['message'] ?? 'Failed to mark all notifications as read',
          statusCode: response.statusCode,
        );
      }
    } on ServerException {
      rethrow;
    } catch (error) {
      throw AppException('Failed to mark all notifications as read: $error');
    }
  }

  @override
  Future<void> deleteNotification({
    required String notificationId,
    required String tenantId,
    required String userId,
  }) async {
    try {
      final response = await apiClient.delete(
        '${ApiEndpoints.notifications}/$notificationId',
        data: {
          'tenantId': tenantId,
          'userId': userId,
        },
      );

      if (response.statusCode != 200) {
        throw ServerException(
          message: response.data['message'] ?? 'Failed to delete notification',
          statusCode: response.statusCode,
        );
      }
    } on ServerException {
      rethrow;
    } catch (error) {
      throw AppException('Failed to delete notification: $error');
    }
  }

  @override
  Future<int> getUnreadNotificationCount({
    required String tenantId,
    required String userId,
  }) async {
    try {
      final response = await apiClient.get(
        '${ApiEndpoints.notifications}/count',
        queryParameters: {
          'tenantId': tenantId,
          'userId': userId,
          'unreadOnly': true,
        },
      );

      if (response.statusCode == 200) {
        return response.data['data']['count'] as int;
      } else {
        throw ServerException(
          message: response.data['message'] ?? 'Failed to get unread notification count',
          statusCode: response.statusCode,
        );
      }
    } on ServerException {
      rethrow;
    } catch (error) {
      throw AppException('Failed to get unread notification count: $error');
    }
  }

  @override
  Future<Map<String, dynamic>> getPerformanceMetrics({
    required String tenantId,
    required DateTimeRange dateRange,
    String? agentId,
  }) async {
    try {
      final queryParams = <String, dynamic>{
        'tenantId': tenantId,
        'startDate': dateRange.start.toIso8601String(),
        'endDate': dateRange.end.toIso8601String(),
      };

      if (agentId != null) {
        queryParams['agentId'] = agentId;
      }

      final response = await apiClient.get(
        ApiEndpoints.performanceMetrics,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        return response.data['data'] as Map<String, dynamic>;
      } else {
        throw ServerException(
          message: response.data['message'] ?? 'Failed to load performance metrics',
          statusCode: response.statusCode,
        );
      }
    } on ServerException {
      rethrow;
    } catch (error) {
      throw AppException('Failed to fetch performance metrics: $error');
    }
  }

  @override
  Future<List<Map<String, dynamic>>> getAgentLeaderboard({
    required String tenantId,
    required DateTimeRange dateRange,
    int limit = 10,
  }) async {
    try {
      final response = await apiClient.get(
        ApiEndpoints.agentLeaderboard,
        queryParameters: {
          'tenantId': tenantId,
          'startDate': dateRange.start.toIso8601String(),
          'endDate': dateRange.end.toIso8601String(),
          'limit': limit,
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> leaderboardData = response.data['data'];
        return leaderboardData.cast<Map<String, dynamic>>();
      } else {
        throw ServerException(
          message: response.data['message'] ?? 'Failed to load agent leaderboard',
          statusCode: response.statusCode,
        );
      }
    } on ServerException {
      rethrow;
    } catch (error) {
      throw AppException('Failed to fetch agent leaderboard: $error');
    }
  }
}