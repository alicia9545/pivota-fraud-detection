import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:sizer/sizer.dart';

/// Interactive spending trends graph with touch-enabled data points
class SpendingTrendsGraph extends StatefulWidget {
  final List<Map<String, dynamic>> spendingData;
  final String period;

  const SpendingTrendsGraph({
    super.key,
    required this.spendingData,
    required this.period,
  });

  @override
  State<SpendingTrendsGraph> createState() => _SpendingTrendsGraphState();
}

class _SpendingTrendsGraphState extends State<SpendingTrendsGraph> {
  int? touchedIndex;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.shadow.withValues(alpha: 0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Spending Trends',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 3.h),
          SizedBox(
            height: 30.h,
            child: Semantics(
              label:
                  'Spending trends line chart showing ${widget.period.toLowerCase()}ly expenses',
              child: LineChart(
                _buildLineChartData(theme),
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeInOut,
              ),
            ),
          ),
        ],
      ),
    );
  }

  LineChartData _buildLineChartData(ThemeData theme) {
    final spots = widget.spendingData.asMap().entries.map((entry) {
      return FlSpot(
        entry.key.toDouble(),
        (entry.value['amount'] as num).toDouble(),
      );
    }).toList();

    return LineChartData(
      gridData: FlGridData(
        show: true,
        drawVerticalLine: false,
        horizontalInterval: 20000,
        getDrawingHorizontalLine: (value) {
          return FlLine(
            color: theme.colorScheme.outline.withValues(alpha: 0.1),
            strokeWidth: 1,
          );
        },
      ),
      titlesData: FlTitlesData(
        show: true,
        rightTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        topTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 30,
            interval: 1,
            getTitlesWidget: (value, meta) {
              if (value.toInt() >= 0 &&
                  value.toInt() < widget.spendingData.length) {
                return Padding(
                  padding: EdgeInsets.only(top: 1.h),
                  child: Text(
                    widget.spendingData[value.toInt()]['label'] as String,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                      fontSize: 10.sp,
                    ),
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ),
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            interval: 20000,
            reservedSize: 45,
            getTitlesWidget: (value, meta) {
              return Text(
                '₦${(value / 1000).toStringAsFixed(0)}k',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                  fontSize: 10.sp,
                ),
              );
            },
          ),
        ),
      ),
      borderData: FlBorderData(show: false),
      minX: 0,
      maxX: (widget.spendingData.length - 1).toDouble(),
      minY: 0,
      maxY: 100000,
      lineBarsData: [
        LineChartBarData(
          spots: spots,
          isCurved: true,
          gradient: LinearGradient(
            colors: [
              theme.colorScheme.primary,
              theme.colorScheme.primaryContainer,
            ],
          ),
          barWidth: 3,
          isStrokeCapRound: true,
          dotData: FlDotData(
            show: true,
            getDotPainter: (spot, percent, barData, index) {
              return FlDotCirclePainter(
                radius: touchedIndex == index ? 6 : 4,
                color: theme.colorScheme.primary,
                strokeWidth: touchedIndex == index ? 3 : 2,
                strokeColor: theme.colorScheme.surface,
              );
            },
          ),
          belowBarData: BarAreaData(
            show: true,
            gradient: LinearGradient(
              colors: [
                theme.colorScheme.primary.withValues(alpha: 0.3),
                theme.colorScheme.primary.withValues(alpha: 0.05),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),
      ],
      lineTouchData: LineTouchData(
        enabled: true,
        touchCallback: (FlTouchEvent event, LineTouchResponse? response) {
          setState(() {
            if (response?.lineBarSpots != null &&
                response!.lineBarSpots!.isNotEmpty) {
              touchedIndex = response.lineBarSpots!.first.spotIndex;
            } else {
              touchedIndex = null;
            }
          });
        },
        touchTooltipData: LineTouchTooltipData(
          tooltipBgColor: theme.colorScheme.primary.withValues(alpha: 0.9),
          tooltipRoundedRadius: 8,
          tooltipPadding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
          getTooltipItems: (List<LineBarSpot> touchedBarSpots) {
            return touchedBarSpots.map((barSpot) {
              final index = barSpot.spotIndex;
              final data = widget.spendingData[index];
              return LineTooltipItem(
                '${data['label']}\n₦${(barSpot.y).toStringAsFixed(0)}',
                theme.textTheme.bodySmall!.copyWith(
                  color: theme.colorScheme.onPrimary,
                  fontWeight: FontWeight.w600,
                ),
              );
            }).toList();
          },
        ),
      ),
    );
  }
}