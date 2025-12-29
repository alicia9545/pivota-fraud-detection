import 'package:flutter/material.dart';

/// Navigation item configuration for bottom navigation bar
enum BottomNavItem {
  home,
  cards,
  statistics,
  settings,
}

/// Custom bottom navigation bar widget for mobile banking application
/// Implements bottom-heavy interaction zone for one-handed operation
/// Provides persistent access to core banking functions with badge indicators
class CustomBottomBar extends StatelessWidget {
  /// Current selected navigation item
  final BottomNavItem currentItem;

  /// Callback when navigation item is tapped
  final ValueChanged<BottomNavItem> onItemSelected;

  /// Optional badge count for home notifications
  final int? homeBadgeCount;

  /// Optional badge count for cards notifications
  final int? cardsBadgeCount;

  /// Optional badge count for statistics notifications
  final int? statisticsBadgeCount;

  /// Optional badge count for settings notifications
  final int? settingsBadgeCount;

  const CustomBottomBar({
    super.key,
    required this.currentItem,
    required this.onItemSelected,
    this.homeBadgeCount,
    this.cardsBadgeCount,
    this.statisticsBadgeCount,
    this.settingsBadgeCount,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: theme.bottomNavigationBarTheme.backgroundColor,
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.08),
            blurRadius: 8.0,
            offset: const Offset(0, -2),
            spreadRadius: 0,
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Container(
          height: 72,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(
                context: context,
                item: BottomNavItem.home,
                icon: Icons.home_rounded,
                label: 'Home',
                badgeCount: homeBadgeCount,
              ),
              _buildNavItem(
                context: context,
                item: BottomNavItem.cards,
                icon: Icons.credit_card_rounded,
                label: 'My Cards',
                badgeCount: cardsBadgeCount,
              ),
              _buildNavItem(
                context: context,
                item: BottomNavItem.statistics,
                icon: Icons.bar_chart_rounded,
                label: 'Statistics',
                badgeCount: statisticsBadgeCount,
              ),
              _buildNavItem(
                context: context,
                item: BottomNavItem.settings,
                icon: Icons.settings_rounded,
                label: 'Settings',
                badgeCount: settingsBadgeCount,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required BuildContext context,
    required BottomNavItem item,
    required IconData icon,
    required String label,
    int? badgeCount,
  }) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isSelected = currentItem == item;

    final itemColor = isSelected
        ? colorScheme.primary
        : theme.bottomNavigationBarTheme.unselectedItemColor ??
            colorScheme.onSurfaceVariant;

    final labelStyle = isSelected
        ? theme.bottomNavigationBarTheme.selectedLabelStyle
        : theme.bottomNavigationBarTheme.unselectedLabelStyle;

    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _handleItemTap(context, item),
          borderRadius: BorderRadius.circular(12),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeInOut,
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    AnimatedScale(
                      scale: isSelected ? 1.1 : 1.0,
                      duration: const Duration(milliseconds: 200),
                      curve: Curves.easeInOut,
                      child: Icon(
                        icon,
                        size: 24,
                        color: itemColor,
                      ),
                    ),
                    if (badgeCount != null && badgeCount > 0)
                      Positioned(
                        right: -8,
                        top: -4,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: colorScheme.error,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: theme.bottomNavigationBarTheme
                                      .backgroundColor ??
                                  colorScheme.surface,
                              width: 2,
                            ),
                          ),
                          constraints: const BoxConstraints(
                            minWidth: 16,
                            minHeight: 16,
                          ),
                          child: Text(
                            badgeCount > 99 ? '99+' : badgeCount.toString(),
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: colorScheme.onError,
                              fontSize: 9,
                              fontWeight: FontWeight.w600,
                              height: 1,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeInOut,
                  style: labelStyle?.copyWith(color: itemColor) ??
                      TextStyle(color: itemColor),
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _handleItemTap(BuildContext context, BottomNavItem item) {
    // Provide haptic feedback for better user experience
    // HapticFeedback.lightImpact(); // Uncomment if haptic feedback is desired

    // Call the callback
    onItemSelected(item);

    // Navigate to the corresponding screen
    final routePath = _getRouteForItem(item);
    if (routePath != null) {
      Navigator.pushReplacementNamed(context, routePath);
    }
  }

  String? _getRouteForItem(BottomNavItem item) {
    switch (item) {
      case BottomNavItem.home:
        return '/home-screen';
      case BottomNavItem.cards:
        return '/my-cards-screen';
      case BottomNavItem.statistics:
        return '/statistics-screen';
      case BottomNavItem.settings:
        return null; // Settings screen not in provided routes
    }
  }
}

/// Extension to easily get current nav item from route
extension BottomNavItemExtension on String {
  BottomNavItem? toBottomNavItem() {
    switch (this) {
      case '/home-screen':
        return BottomNavItem.home;
      case '/my-cards-screen':
        return BottomNavItem.cards;
      case '/statistics-screen':
        return BottomNavItem.statistics;
      default:
        return null;
    }
  }
}
