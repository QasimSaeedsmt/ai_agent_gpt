import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:multi_tenant_ai_agent/frontend/lib/src/features/dashboard/blocs/dashboard_bloc.dart';
import 'package:multi_tenant_ai_agent/frontend/lib/src/features/dashboard/models/notification.dart' as model;
import 'package:multi_tenant_ai_agent/frontend/lib/src/core/constants/app_colors.dart';
import 'package:multi_tenant_ai_agent/frontend/lib/src/core/constants/app_dimensions.dart';
import 'package:multi_tenant_ai_agent/frontend/lib/src/core/utils/date_utils.dart';

import '../../../core/constants/app_colors.dart';
import '../blocs/dashboard_bloc.dart';

class NotificationBell extends StatefulWidget {
  final VoidCallback? onNotificationsTap;

  const NotificationBell({super.key, this.onNotificationsTap});

  @override
  State<NotificationBell> createState() => _NotificationBellState();
}

class _NotificationBellState extends State<NotificationBell> {
  final GlobalKey _notificationKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardBloc, DashboardState>(
      builder: (context, state) {
        final unreadCount = state.notifications
            .where((notification) => !notification.isRead)
            .length;

        return Stack(
          children: [
            IconButton(
              key: _notificationKey,
              icon: Icon(
                Icons.notifications,
                color: AppColors.textPrimary,
                size: AppDimensions.iconSizeMedium,
              ),
              onPressed: _showNotificationMenu,
            ),
            if (unreadCount > 0)
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: AppColors.error,
                    shape: BoxShape.circle,
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 16,
                    minHeight: 16,
                  ),
                  child: Text(
                    unreadCount > 9 ? '9+' : unreadCount.toString(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  void _showNotificationMenu() {
    final RenderBox renderBox =
    _notificationKey.currentContext?.findRenderObject() as RenderBox;
    final offset = renderBox.localToGlobal(Offset.zero);

    showMenu(
      context: context,
      position: RelativeRect.fromLTRB(
        offset.dx - 300,
        offset.dy + renderBox.size.height,
        offset.dx,
        offset.dy,
      ),
      items: _buildNotificationMenuItems(),
    ).then((value) {
      if (value != null && widget.onNotificationsTap != null) {
        widget.onNotificationsTap!();
      }
    });
  }

  List<PopupMenuEntry<dynamic>> _buildNotificationMenuItems() {
    final state = context.read<DashboardBloc>().state;
    final notifications = state.notifications.take(5).toList();

    if (notifications.isEmpty) {
      return [
        PopupMenuItem(
          child: Padding(
            padding: const EdgeInsets.all(AppDimensions.paddingMedium),
            child: Text(
              'No notifications',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ),
      ];
    }

    return [
      PopupMenuItem(
        enabled: false,
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.paddingMedium),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Notifications',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (state.notifications.length > 5)
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                    if (widget.onNotificationsTap != null) {
                      widget.onNotificationsTap!();
                    }
                  },
                  child: const Text('View All'),
                ),
            ],
          ),
        ),
      ),
      const PopupMenuDivider(),
      ...notifications.map((notification) => PopupMenuItem(
        child: NotificationMenuItem(notification: notification),
      )),
      const PopupMenuDivider(),
      PopupMenuItem(
        child: TextButton(
          onPressed: () {
            context.read<DashboardBloc>().add(MarkAllNotificationsAsRead());
            Navigator.pop(context);
          },
          child: const Text('Mark all as read'),
        ),
      ),
    ];
  }
}

class NotificationMenuItem extends StatelessWidget {
  final model.Notification notification;

  const NotificationMenuItem({super.key, required this.notification});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      padding: const EdgeInsets.all(AppDimensions.paddingMedium),
      decoration: BoxDecoration(
        color: notification.isRead
            ? Colors.transparent
            : AppColors.primary.withOpacity(0.05),
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusSmall),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  notification.title,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight:
                    notification.isRead ? FontWeight.normal : FontWeight.bold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (!notification.isRead)
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppDimensions.spacingXSmall),
          Text(
            notification.message,
            style: Theme.of(context).textTheme.bodySmall,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: AppDimensions.spacingXSmall),
          Text(
            DateUtils.formatRelativeTime(notification.timestamp),
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class NotificationListScreen extends StatelessWidget {
  const NotificationListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          BlocBuilder<DashboardBloc, DashboardState>(
            builder: (context, state) {
              final unreadCount = state.notifications
                  .where((notification) => !notification.isRead)
                  .length;

              if (unreadCount == 0) return const SizedBox.shrink();

              return TextButton(
                onPressed: () {
                  context.read<DashboardBloc>().add(MarkAllNotificationsAsRead());
                },
                child: const Text('Mark all as read'),
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<DashboardBloc, DashboardState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.notifications.isEmpty) {
            return const Center(
              child: Text('No notifications'),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(AppDimensions.paddingMedium),
            itemCount: state.notifications.length,
            separatorBuilder: (context, index) =>
            const SizedBox(height: AppDimensions.spacingSmall),
            itemBuilder: (context, index) {
              final notification = state.notifications[index];
              return NotificationListTile(notification: notification);
            },
          );
        },
      ),
    );
  }
}

class NotificationListTile extends StatelessWidget {
  final model.Notification notification;

  const NotificationListTile({super.key, required this.notification});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.all(AppDimensions.paddingMedium),
      leading: Container(
        padding: const EdgeInsets.all(AppDimensions.paddingSmall),
        decoration: BoxDecoration(
          color: _getNotificationColor(notification.type).withOpacity(0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(
          _getNotificationIcon(notification.type),
          size: AppDimensions.iconSizeMedium,
          color: _getNotificationColor(notification.type),
        ),
      ),
      title: Text(
        notification.title,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          fontWeight: notification.isRead ? FontWeight.normal : FontWeight.bold,
        ),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: AppDimensions.spacingXSmall),
          Text(notification.message),
          const SizedBox(height: AppDimensions.spacingXSmall),
          Text(
            DateUtils.formatDateTime(notification.timestamp),
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
      trailing: !notification.isRead
          ? Container(
        width: 12,
        height: 12,
        decoration: const BoxDecoration(
          color: AppColors.primary,
          shape: BoxShape.circle,
        ),
      )
          : null,
      onTap: () {
        if (!notification.isRead) {
          context.read<DashboardBloc>().add(MarkNotificationAsRead( notificationId: notification.id));
        }
        _handleNotificationAction(notification, context);
      },
    );
  }

  void _handleNotificationAction(model.Notification notification, BuildContext context) {
    switch (notification.type) {
      case model.NotificationType.call:
      // Navigate to call detail
        break;
      case model.NotificationType.lead:
      // Navigate to lead detail
        break;
      case model.NotificationType.message:
      // Navigate to message
        break;
      case model.NotificationType.system:
      // Handle system notification
        break;
    }
  }

  IconData _getNotificationIcon(model.NotificationType type) {
    switch (type) {
      case model.NotificationType.call:
        return Icons.phone;
      case model.NotificationType.lead:
        return Icons.leaderboard;
      case model.NotificationType.message:
        return Icons.message;
      case model.NotificationType.system:
        return Icons.settings;
      default:
        return Icons.notifications;
    }
  }

  Color _getNotificationColor(model.NotificationType type) {
    switch (type) {
      case model.NotificationType.call:
        return AppColors.primary;
      case model.NotificationType.lead:
        return AppColors.success;
      case model.NotificationType.message:
        return AppColors.info;
      case model.NotificationType.system:
        return AppColors.warning;
      default:
        return AppColors.textSecondary;
    }
  }
}