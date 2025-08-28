import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';


import '../models/notification_type.dart';
import '../models/recent_activity.dart';
import '../repositories/dashboard_repositories.dart';

part 'dashboard_event.dart';
part 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final DashboardRepository dashboardRepository;

  DashboardBloc({required this.dashboardRepository}) : super(DashboardState.initial()) {
    on<LoadDashboardStats>(_onLoadDashboardStats);
    on<LoadRecentActivities>(_onLoadRecentActivities);
    on<LoadNotifications>(_onLoadNotifications);
    on<MarkNotificationAsRead>(_onMarkNotificationAsRead);
    on<MarkAllNotificationsAsRead>(_onMarkAllNotificationsAsRead);
    on<DeleteNotification>(_onDeleteNotification);
    on<RefreshDashboard>(_onRefreshDashboard);
    on<FilterActivities>(_onFilterActivities);
    on<FilterNotifications>(_onFilterNotifications);
  }

  Future<void> _onLoadDashboardStats(
      LoadDashboardStats event,
      Emitter<DashboardState> emit,
      ) async {
    try {
      if (state.status == DashboardStatus.initial) {
        emit(state.copyWith(status: DashboardStatus.loading));
      }

      final stats = await dashboardRepository.getDashboardStats(
        tenantId: event.tenantId,
        dateRange: event.dateRange,
      );

      emit(state.copyWith(
        status: DashboardStatus.loaded,
        stats: stats,
        partialErrors: {...state.partialErrors}..remove('stats'),
      ));
    } catch (error) {
      emit(state.copyWith(
        status: state.status == DashboardStatus.initial ? DashboardStatus.error : DashboardStatus.partialError,
        errorMessage: state.status == DashboardStatus.initial ? error.toString() : null,
        partialErrors: {...state.partialErrors}..['stats'] = error.toString(),
      ));
    }
  }

  Future<void> _onLoadRecentActivities(
      LoadRecentActivities event,
      Emitter<DashboardState> emit,
      ) async {
    try {
      if (event.offset == 0) {
        emit(state.copyWith(status: DashboardStatus.loading));
      }

      final activities = await dashboardRepository.getRecentActivities(
        tenantId: event.tenantId,
        limit: event.limit,
        offset: event.offset,
      );

      final hasReachedMax = activities.length < event.limit;

      emit(state.copyWith(
        status: DashboardStatus.loaded,
        recentActivities: event.offset == 0 ? activities : [...state.recentActivities, ...activities],
        hasReachedMaxActivities: hasReachedMax,
        partialErrors: {...state.partialErrors}..remove('activities'),
      ));
    } catch (error) {
      emit(state.copyWith(
        status: state.status == DashboardStatus.initial ? DashboardStatus.error : DashboardStatus.partialError,
        errorMessage: state.status == DashboardStatus.initial ? error.toString() : null,
        partialErrors: {...state.partialErrors}..['activities'] = error.toString(),
      ));
    }
  }

  Future<void> _onLoadNotifications(
      LoadNotifications event,
      Emitter<DashboardState> emit,
      ) async {
    try {
      if (event.offset == 0) {
        emit(state.copyWith(status: DashboardStatus.loading));
      }

      final notifications = await dashboardRepository.getNotifications(
        tenantId: event.tenantId,
        userId: event.userId,
        unreadOnly: event.unreadOnly,
        limit: event.limit,
        offset: event.offset,
      );

      final hasReachedMax = notifications.length < event.limit;

      emit(state.copyWith(
        status: DashboardStatus.loaded,
        notifications: event.offset == 0 ? notifications : [...state.notifications, ...notifications],
        hasReachedMaxNotifications: hasReachedMax,
        partialErrors: {...state.partialErrors}..remove('notifications'),
      ));
    } catch (error) {
      emit(state.copyWith(
        status: state.status == DashboardStatus.initial ? DashboardStatus.error : DashboardStatus.partialError,
        errorMessage: state.status == DashboardStatus.initial ? error.toString() : null,
        partialErrors: {...state.partialErrors}..['notifications'] = error.toString(),
      ));
    }
  }

  Future<void> _onMarkNotificationAsRead(
      MarkNotificationAsRead event,
      Emitter<DashboardState> emit,
      ) async {
    try {
      await dashboardRepository.markNotificationAsRead(
        notificationId: event.notificationId,
        tenantId: event.tenantId,
        userId: event.userId,
      );

      final updatedNotifications = state.notifications.map((notification) {
        if (notification.id == event.notificationId) {
          return notification.copyWith(isRead: true);
        }
        return notification;
      }).toList();

      emit(state.copyWith(notifications: updatedNotifications));
    } catch (error) {
      emit(state.copyWith(
        errorMessage: error.toString(),
        partialErrors: {...state.partialErrors}..['markRead'] = error.toString(),
      ));
    }
  }

  Future<void> _onMarkAllNotificationsAsRead(
      MarkAllNotificationsAsRead event,
      Emitter<DashboardState> emit,
      ) async {
    try {
      await dashboardRepository.markAllNotificationsAsRead(
        tenantId: event.tenantId,
        userId: event.userId,
      );

      final updatedNotifications = state.notifications
          .map((notification) => notification.copyWith(isRead: true))
          .toList();

      emit(state.copyWith(notifications: updatedNotifications));
    } catch (error) {
      emit(state.copyWith(
        errorMessage: error.toString(),
        partialErrors: {...state.partialErrors}..['markAllRead'] = error.toString(),
      ));
    }
  }

  Future<void> _onDeleteNotification(
      DeleteNotification event,
      Emitter<DashboardState> emit,
      ) async {
    try {
      await dashboardRepository.deleteNotification(
        notificationId: event.notificationId,
        tenantId: event.tenantId,
        userId: event.userId,
      );

      final updatedNotifications = state.notifications
          .where((notification) => notification.id != event.notificationId)
          .toList();

      emit(state.copyWith(notifications: updatedNotifications));
    } catch (error) {
      emit(state.copyWith(
        errorMessage: error.toString(),
        partialErrors: {...state.partialErrors}..['deleteNotification'] = error.toString(),
      ));
    }
  }

  Future<void> _onRefreshDashboard(
      RefreshDashboard event,
      Emitter<DashboardState> emit,
      ) async {
    try {
      emit(state.copyWith(status: DashboardStatus.refreshing));

      final [stats, activities, notifications] = await Future.wait([
        dashboardRepository.getDashboardStats(tenantId: event.tenantId),
        dashboardRepository.getRecentActivities(tenantId: event.tenantId, limit: 20, offset: 0),
        dashboardRepository.getNotifications(
          tenantId: event.tenantId,
          userId: event.userId,
          limit: 50,
          offset: 0,
        ),
      ]);

      emit(state.copyWith(
        status: DashboardStatus.loaded,
        stats: stats,
        recentActivities: activities,
        notifications: notifications,
        hasReachedMaxActivities: activities.length < 20,
        hasReachedMaxNotifications: notifications.length < 50,
        partialErrors: {},
      ));
    } catch (error) {
      emit(state.copyWith(
        status: DashboardStatus.error,
        errorMessage: error.toString(),
        partialErrors: {},
      ));
    }
  }

  Future<void> _onFilterActivities(
      FilterActivities event,
      Emitter<DashboardState> emit,
      ) async {
    emit(state.copyWith(
      currentActivityFilter: event.activityType,
    ));

    add(LoadRecentActivities(
      tenantId: event.tenantId,
      limit: 20,
      offset: 0,
    ));
  }

  Future<void> _onFilterNotifications(
      FilterNotifications event,
      Emitter<DashboardState> emit,
      ) async {
    emit(state.copyWith(
      currentNotificationFilter: event.notificationType,
    ));

    add(LoadNotifications(
      tenantId: event.tenantId,
      userId: event.userId,
      unreadOnly: event.unreadOnly ?? false,
      limit: 50,
      offset: 0,
    ));
  }
}