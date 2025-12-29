import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

/// Balance Card Widget
/// Displays current account balance with privacy toggle
class BalanceCardWidget extends StatelessWidget {
  final double balance;
  final bool isVisible;
  final VoidCallback onToggleVisibility;
  final DateTime lastUpdated;

  const BalanceCardWidget({
    super.key,
    required this.balance,
    required this.isVisible,
    required this.onToggleVisibility,
    required this.lastUpdated,
  });

  String _formatBalance(double amount) {
    final formatter = NumberFormat.currency(
      symbol: '₦',
      decimalDigits: 2,
    );
    return formatter.format(amount);
  }

  String _formatLastUpdated(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else {
      return DateFormat('MMM dd, HH:mm').format(dateTime);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      constraints: BoxConstraints(
        minHeight: 20.h,
        maxHeight: 25.h,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            theme.colorScheme.primary,
            theme.colorScheme.primaryContainer,
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.primary.withValues(alpha: 0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(4.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Header with secure connection indicator
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    CustomIconWidget(
                      iconName: 'lock',
                      size: 16,
                      color: theme.colorScheme.onPrimary.withValues(alpha: 0.8),
                    ),
                    SizedBox(width: 1.w),
                    Text(
                      'Secure Connection',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color:
                            theme.colorScheme.onPrimary.withValues(alpha: 0.8),
                        fontSize: 10.sp,
                      ),
                    ),
                  ],
                ),
                IconButton(
                  onPressed: onToggleVisibility,
                  icon: CustomIconWidget(
                    iconName: isVisible ? 'visibility' : 'visibility_off',
                    size: 20,
                    color: theme.colorScheme.onPrimary,
                  ),
                  tooltip: isVisible ? 'Hide balance' : 'Show balance',
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),

            // Balance amount
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Total Balance',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onPrimary.withValues(alpha: 0.9),
                    fontSize: 12.sp,
                  ),
                ),
                SizedBox(height: 1.h),
                isVisible
                    ? Text(
                        _formatBalance(balance),
                        style: theme.textTheme.displaySmall?.copyWith(
                          color: theme.colorScheme.onPrimary,
                          fontWeight: FontWeight.w700,
                          fontSize: 28.sp,
                          letterSpacing: -0.5,
                        ),
                      )
                    : Row(
                        children: List.generate(
                          8,
                          (index) => Padding(
                            padding: EdgeInsets.only(right: 1.w),
                            child: Container(
                              width: 2.w,
                              height: 2.w,
                              decoration: BoxDecoration(
                                color: theme.colorScheme.onPrimary,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ),
                      ),
              ],
            ),

            // Last updated timestamp
            Row(
              children: [
                CustomIconWidget(
                  iconName: 'schedule',
                  size: 12,
                  color: theme.colorScheme.onPrimary.withValues(alpha: 0.7),
                ),
                SizedBox(width: 1.w),
                Text(
                  'Updated ${_formatLastUpdated(lastUpdated)}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onPrimary.withValues(alpha: 0.7),
                    fontSize: 10.sp,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
