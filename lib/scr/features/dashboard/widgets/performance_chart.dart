import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:multi_tenant_ai_agent/frontend/lib/src/core/constants/app_colors.dart';
import 'package:multi_tenant_ai_agent/frontend/lib/src/core/constants/app_dimensions.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';

class PerformanceChart extends StatelessWidget {
  final List<ChartData> data;
  final ChartType type;
  final String title;
  final String? subtitle;

  const PerformanceChart({
    super.key,
    required this.data,
    required this.type,
    required this.title,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: AppDimensions.elevationSmall,
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.paddingLarge),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: AppDimensions.spacingLarge),
            SizedBox(
              height: 200,
              child: _buildChart(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        if (subtitle != null)
          Padding(
            padding: const EdgeInsets.only(top: AppDimensions.spacingXSmall),
            child: Text(
              subtitle!,
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildChart() {
    switch (type) {
      case ChartType.line:
        return _buildLineChart();
      case ChartType.bar:
        return _buildBarChart();
      case ChartType.pie:
        return _buildPieChart();
    }
  }

  Widget _buildLineChart() {
    return LineChart(
      LineChartData(
        gridData: const FlGridData(show: false),
        titlesData: const FlTitlesData(show: false),
        borderData: FlBorderData(
          show: true,
          border: Border.all(
            color: AppColors.border,
            width: 1,
          ),
        ),
        lineBarsData: [
          LineChartBarData(
            spots: data.asMap().entries.map((entry) {
              return FlSpot(entry.key.toDouble(), entry.value.value);
            }).toList(),
            isCurved: true,
            color: AppColors.primary,
            barWidth: 3,
            belowBarData: BarAreaData(
              show: true,
              color: AppColors.primary.withOpacity(0.1),
            ),
            dotData: const FlDotData(show: false),
          ),
        ],
      ),
    );
  }

  Widget _buildBarChart() {
    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        gridData: const FlGridData(show: false),
        titlesData: FlTitlesData(
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                final index = value.toInt();
                if (index >= 0 && index < data.length) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(
                      data[index].label,
                      style: const TextStyle(
                        fontSize: 10,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  );
                }
                return const Text('');
              },
            ),
          ),
          leftTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
        ),
        borderData: FlBorderData(
          show: true,
          border: Border.all(
            color: AppColors.border,
            width: 1,
          ),
        ),
        barGroups: data.asMap().entries.map((entry) {
          return BarChartGroupData(
            x: entry.key,
            barRods: [
              BarChartRodData(
                toY: entry.value.value,
                color: AppColors.primary,
                width: 16,
                borderRadius: BorderRadius.circular(4),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _buildPieChart() {
    return PieChart(
      PieChartData(
        sections: data.map((item) {
          return PieChartSectionData(
            value: item.value,
            color: item.color ?? AppColors.primary,
            title: item.label,
            radius: 40,
            titleStyle: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          );
        }).toList(),
        centerSpaceRadius: 40,
      ),
    );
  }
}

class ChartData {
  final String label;
  final double value;
  final Color? color;

  ChartData({
    required this.label,
    required this.value,
    this.color,
  });
}

enum ChartType {
  line,
  bar,
  pie,
}

class PerformanceMetricsGrid extends StatelessWidget {
  final List<PerformanceMetric> metrics;

  const PerformanceMetricsGrid({super.key, required this.metrics});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(AppDimensions.paddingMedium),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: AppDimensions.spacingMedium,
        mainAxisSpacing: AppDimensions.spacingMedium,
        childAspectRatio: 1.5,
      ),
      itemCount: metrics.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return PerformanceMetricCard(metric: metrics[index]);
      },
    );
  }
}

class PerformanceMetricCard extends StatelessWidget {
  final PerformanceMetric metric;

  const PerformanceMetricCard({super.key, required this.metric});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: AppDimensions.elevationSmall,
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.paddingLarge),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  metric.title,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
                if (metric.icon != null)
                  Icon(
                    metric.icon,
                    size: 16,
                    color: metric.color,
                  ),
              ],
            ),
            const SizedBox(height: AppDimensions.spacingMedium),
            Text(
              metric.value,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            if (metric.change != null)
              Padding(
                padding: const EdgeInsets.only(top: AppDimensions.spacingXSmall),
                child: Row(
                  children: [
                    Icon(
                      metric.change!.isPositive ? Icons.arrow_upward : Icons.arrow_downward,
                      size: 12,
                      color: metric.change!.isPositive ? AppColors.success : AppColors.error,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${metric.change!.percentage}%',
                      style: TextStyle(
                        fontSize: 12,
                        color: metric.change!.isPositive ? AppColors.success : AppColors.error,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      metric.change!.period,
                      style: const TextStyle(
                        fontSize: 12,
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
}

class PerformanceMetric {
  final String title;
  final String value;
  final IconData? icon;
  final Color color;
  final MetricChange? change;

  PerformanceMetric({
    required this.title,
    required this.value,
    this.icon,
    this.color = AppColors.primary,
    this.change,
  });
}

class MetricChange {
  final double percentage;
  final String period;
  final bool isPositive;

  MetricChange({
    required this.percentage,
    required this.period,
    this.isPositive = true,
  });
}