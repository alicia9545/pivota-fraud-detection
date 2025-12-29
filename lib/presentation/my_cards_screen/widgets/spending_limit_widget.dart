import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

/// Spending Limit Widget - Displays monthly spending limit with progress indicator
class SpendingLimitWidget extends StatelessWidget {
  final double monthlyLimit;
  final double currentSpending;
  final String currency;
  final String month;

  const SpendingLimitWidget({
    super.key,
    required this.monthlyLimit,
    required this.currentSpending,
    required this.currency,
    required this.month,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final percentage = (currentSpending / monthlyLimit).clamp(0.0, 1.0);
    final remainingAmount = monthlyLimit - currentSpending;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w),
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: theme.cardColor,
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Monthly Spending Limit',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
                decoration: BoxDecoration(
                  color:
                      _getStatusColor(percentage, theme).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  month,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: _getStatusColor(percentage, theme),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 3.h),
          Row(
            children: [
              CircularPercentIndicator(
                radius: 15.w,
                lineWidth: 3.w,
                percent: percentage,
                center: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '${(percentage * 100).toStringAsFixed(0)}%',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: _getStatusColor(percentage, theme),
                      ),
                    ),
                    Text(
                      'Used',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                progressColor: _getStatusColor(percentage, theme),
                backgroundColor:
                    theme.colorScheme.outline.withValues(alpha: 0.2),
                circularStrokeCap: CircularStrokeCap.round,
                animation: true,
                animationDuration: 1000,
              ),
              SizedBox(width: 4.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildAmountRow(
                      theme,
                      'Current Spending',
                      '$currency${_formatAmount(currentSpending)}',
                      _getStatusColor(percentage, theme),
                    ),
                    SizedBox(height: 1.h),
                    _buildAmountRow(
                      theme,
                      'Monthly Limit',
                      '$currency${_formatAmount(monthlyLimit)}',
                      theme.colorScheme.onSurfaceVariant,
                    ),
                    SizedBox(height: 1.h),
                    _buildAmountRow(
                      theme,
                      'Remaining',
                      '$currency${_formatAmount(remainingAmount)}',
                      remainingAmount > 0
                          ? theme.colorScheme.primary
                          : theme.colorScheme.error,
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 2.h),
          LinearPercentIndicator(
            lineHeight: 1.h,
            percent: percentage,
            backgroundColor: theme.colorScheme.outline.withValues(alpha: 0.2),
            progressColor: _getStatusColor(percentage, theme),
            barRadius: const Radius.circular(4),
            animation: true,
            animationDuration: 1000,
          ),
          SizedBox(height: 2.h),
          if (percentage >= 0.8)
            Container(
              padding: EdgeInsets.all(2.w),
              decoration: BoxDecoration(
                color: percentage >= 1.0
                    ? theme.colorScheme.error.withValues(alpha: 0.1)
                    : theme.colorScheme.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  CustomIconWidget(
                    iconName: percentage >= 1.0 ? 'warning' : 'info',
                    size: 20,
                    color: percentage >= 1.0
                        ? theme.colorScheme.error
                        : theme.colorScheme.primary,
                  ),
                  SizedBox(width: 2.w),
                  Expanded(
                    child: Text(
                      percentage >= 1.0
                          ? 'You have exceeded your monthly spending limit'
                          : 'You are approaching your monthly spending limit',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: percentage >= 1.0
                            ? theme.colorScheme.error
                            : theme.colorScheme.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildAmountRow(
      ThemeData theme, String label, String amount, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        Text(
          amount,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: color,
          ),
        ),
      ],
    );
  }

  Color _getStatusColor(double percentage, ThemeData theme) {
    if (percentage >= 1.0) {
      return theme.colorScheme.error;
    } else if (percentage >= 0.8) {
      return const Color(0xFFF59E0B); // Warning color
    } else {
      return theme.colorScheme.primary;
    }
  }

  String _formatAmount(double amount) {
    if (amount >= 1000000) {
      return '${(amount / 1000000).toStringAsFixed(2)}M';
    } else if (amount >= 1000) {
      return '${(amount / 1000).toStringAsFixed(2)}K';
    } else {
      return amount.toStringAsFixed(2);
    }
  }
}
