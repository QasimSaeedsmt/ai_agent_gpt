import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:multi_tenant_ai_agent/frontend/lib/src/features/dashboard/blocs/dashboard_bloc.dart';
import 'package:multi_tenant_ai_agent/frontend/lib/src/features/dashboard/models/recent_activity.dart';
import 'package:multi_tenant_ai_agent/frontend/lib/src/core/constants/app_colors.dart';


import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../models/recent_activity.dart';

class ActivityList extends StatelessWidget {
  final VoidCallback? onViewAll;

  const ActivityList({super.key, this.onViewAll});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardBloc, DashboardState>(
      builder: (context, state) {
        final activities = state.recentActivities;

        if (state.isLoading && activities.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        if (activities.isEmpty) {
          return const EmptyActivityState();
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding:  EdgeInsets.symmetric(
                horizontal: AppDimensions.paddingMedium,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Recent Activity',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (onViewAll != null)
                    TextButton(
                      onPressed: onViewAll,
                      child: const Text('View All'),
                    ),
                ],
              ),
            ),
            const SizedBox(height: AppDimensions.spacingSmall),
            ListView.separated(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.paddingMedium,
              ),
              itemCount: activities.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              separatorBuilder: (context, index) =>
              const SizedBox(height: AppDimensions.spacingSmall),
              itemBuilder: (context, index) {
                return ActivityListItem(activity: activities[index]);
              },
            ),
          ],
        );
      },
    );
  }
}

class ActivityListItem extends StatelessWidget {
  final RecentActivity activity;

  const ActivityListItem({super.key, required this.activity});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: AppDimensions.elevationSmall,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusMedium),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.paddingMedium),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildActivityIcon(),
            const SizedBox(width: AppDimensions.spacingMedium),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    activity.description,
                    style: Theme.of(context).textTheme.bodyMedium,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppDimensions.spacingXSmall),
                  Text(
                    DateUtils.formatRelativeTime(activity.timestamp),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActivityIcon() {
    IconData icon;
    Color color;

    switch (activity.type) {
      case ActivityType.call:
        icon = Icons.phone;
        color = AppColors.primary;
        break;
      case ActivityType.message:
        icon = Icons.message;
        color = AppColors.info;
        break;
      case ActivityType.lead:
        icon = Icons.leaderboard;
        color = AppColors.success;
        break;
      case ActivityType.system:
        icon = Icons.settings;
        color = AppColors.warning;
        break;
      default:
        icon = Icons.notifications;
        color = AppColors.textSecondary;
    }

    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingSmall),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: AppDimensions.iconSizeSmall, color: color),
    );
  }
}

class EmptyActivityState extends StatelessWidget {
  const EmptyActivityState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.notifications_none,
            size: AppDimensions.iconSizeXLarge,
            color: AppColors.textSecondary,
          ),
          const SizedBox(height: AppDimensions.spacingMedium),
          Text(
            'No recent activity',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: AppDimensions.spacingXSmall),
          Text(
            'Your activity will appear here',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppColors.textTertiary,
            ),
          ),
        ],
      ),
    );
  }
}