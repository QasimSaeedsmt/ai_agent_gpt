import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:multi_tenant_ai_agent/frontend/lib/src/features/dashboard/blocs/dashboard_bloc.dart';
import 'package:multi_tenant_ai_agent/frontend/lib/src/core/constants/app_colors.dart';
import 'package:multi_tenant_ai_agent/frontend/lib/src/core/constants/app_dimensions.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../blocs/dashboard_bloc.dart';

class StatsCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  final bool isLoading;

  const StatsCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: AppDimensions.elevationSmall,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusMedium),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.paddingLarge),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.all(AppDimensions.paddingSmall),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    icon,
                    color: color,
                    size: AppDimensions.iconSizeMedium,
                  ),
                ),
                if (isLoading)
                  const SizedBox(
                    width: AppDimensions.iconSizeSmall,
                    height: AppDimensions.iconSizeSmall,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
              ],
            ),
            const SizedBox(height: AppDimensions.spacingMedium),
            Text(
              title,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: AppDimensions.spacingXSmall),
            Text(
              isLoading ? '--' : value,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class StatsCardGrid extends StatelessWidget {
  const StatsCardGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardBloc, DashboardState>(
      builder: (context, state) {
        return GridView(
          padding: const EdgeInsets.all(AppDimensions.paddingMedium),
          gridDelegate:  SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: AppDimensions.spacingMedium,
            mainAxisSpacing: AppDimensions.spacingMedium,
            childAspectRatio: 1.2,
          ),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            StatsCard(
              title: 'Total Calls',
              value: state.stats.totalCalls.toString(),
              icon: Icons.phone,
              color: AppColors.primary,
              isLoading: state.isLoading,
            ),
            StatsCard(
              title: 'New Leads',
              value: state.stats.newLeads.toString(),
              icon: Icons.leaderboard,
              color: AppColors.success,
              isLoading: state.isLoading,
            ),
            StatsCard(
              title: 'Messages Sent',
              value: state.stats.messagesSent.toString(),
              icon: Icons.message,
              color: AppColors.info,
              isLoading: state.isLoading,
            ),
            StatsCard(
              title: 'Conversion Rate',
              value: '${state.stats.conversionRate.toStringAsFixed(1)}%',
              icon: Icons.trending_up,
              color: AppColors.warning,
              isLoading: state.isLoading,
            ),
          ],
        );
      },
    );
  }
}