import 'package:flutter/material.dart';

/// App bar variant types for different screen contexts
enum AppBarVariant {
  /// Standard app bar with title and optional actions
  standard,

  /// App bar with back button for navigation
  withBack,

  /// App bar with search functionality
  withSearch,

  /// Transparent app bar for overlay contexts
  transparent,

  /// App bar with profile/account information
  withProfile,
}

/// Custom app bar widget for mobile banking application
/// Implements clean, professional interface with security visibility
/// Supports multiple variants for different screen contexts
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  /// Title text displayed in the app bar
  final String? title;

  /// Subtitle text displayed below title (optional)
  final String? subtitle;

  /// App bar variant determining layout and functionality
  final AppBarVariant variant;

  /// Leading widget (overrides default back button if provided)
  final Widget? leading;

  /// List of action widgets displayed on the right
  final List<Widget>? actions;

  /// Callback when back button is pressed
  final VoidCallback? onBackPressed;

  /// Callback when search is triggered (for withSearch variant)
  final VoidCallback? onSearchPressed;

  /// Profile image URL (for withProfile variant)
  final String? profileImageUrl;

  /// Profile name (for withProfile variant)
  final String? profileName;

  /// Whether to show notification badge
  final bool showNotificationBadge;

  /// Notification badge count
  final int notificationCount;

  /// Whether to center the title
  final bool centerTitle;

  /// Custom background color (overrides theme)
  final Color? backgroundColor;

  /// Custom elevation (overrides theme)
  final double? elevation;

  const CustomAppBar({
    super.key,
    this.title,
    this.subtitle,
    this.variant = AppBarVariant.standard,
    this.leading,
    this.actions,
    this.onBackPressed,
    this.onSearchPressed,
    this.profileImageUrl,
    this.profileName,
    this.showNotificationBadge = false,
    this.notificationCount = 0,
    this.centerTitle = true,
    this.backgroundColor,
    this.elevation,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return AppBar(
      backgroundColor: _getBackgroundColor(theme),
      foregroundColor: theme.appBarTheme.foregroundColor,
      elevation: elevation ??
          (variant == AppBarVariant.transparent
              ? 0
              : theme.appBarTheme.elevation),
      centerTitle: centerTitle,
      leading: _buildLeading(context),
      title: _buildTitle(context),
      actions: _buildActions(context),
      automaticallyImplyLeading: false,
    );
  }

  Color? _getBackgroundColor(ThemeData theme) {
    if (backgroundColor != null) return backgroundColor;
    if (variant == AppBarVariant.transparent) return Colors.transparent;
    return theme.appBarTheme.backgroundColor;
  }

  Widget? _buildLeading(BuildContext context) {
    if (leading != null) return leading;

    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    switch (variant) {
      case AppBarVariant.withBack:
        return IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: onBackPressed ?? () => Navigator.of(context).pop(),
          tooltip: 'Back',
        );

      case AppBarVariant.withProfile:
        if (profileImageUrl != null) {
          return Padding(
            padding: const EdgeInsets.only(left: 16),
            child: CircleAvatar(
              radius: 20,
              backgroundImage: NetworkImage(profileImageUrl!),
              backgroundColor: colorScheme.primary.withValues(alpha: 0.1),
            ),
          );
        }
        return Padding(
          padding: const EdgeInsets.only(left: 16),
          child: CircleAvatar(
            radius: 20,
            backgroundColor: colorScheme.primary.withValues(alpha: 0.1),
            child: Icon(
              Icons.person_rounded,
              color: colorScheme.primary,
              size: 24,
            ),
          ),
        );

      default:
        return null;
    }
  }

  Widget? _buildTitle(BuildContext context) {
    final theme = Theme.of(context);

    if (variant == AppBarVariant.withProfile && profileName != null) {
      return Column(
        crossAxisAlignment:
            centerTitle ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Welcome back,',
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.appBarTheme.foregroundColor?.withValues(alpha: 0.7),
            ),
          ),
          Text(
            profileName!,
            style: theme.appBarTheme.titleTextStyle,
          ),
        ],
      );
    }

    if (title == null) return null;

    if (subtitle != null) {
      return Column(
        crossAxisAlignment:
            centerTitle ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title!,
            style: theme.appBarTheme.titleTextStyle,
          ),
          Text(
            subtitle!,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.appBarTheme.foregroundColor?.withValues(alpha: 0.7),
            ),
          ),
        ],
      );
    }

    return Text(
      title!,
      style: theme.appBarTheme.titleTextStyle,
    );
  }

  List<Widget>? _buildActions(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final List<Widget> actionWidgets = [];

    // Add search button for withSearch variant
    if (variant == AppBarVariant.withSearch) {
      actionWidgets.add(
        IconButton(
          icon: const Icon(Icons.search_rounded, size: 24),
          onPressed: onSearchPressed,
          tooltip: 'Search',
        ),
      );
    }

    // Add notification button with badge
    if (showNotificationBadge) {
      actionWidgets.add(
        Stack(
          clipBehavior: Clip.none,
          children: [
            IconButton(
              icon: const Icon(Icons.notifications_rounded, size: 24),
              onPressed: () {
                // Handle notification tap
              },
              tooltip: 'Notifications',
            ),
            if (notificationCount > 0)
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: colorScheme.error,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: theme.appBarTheme.backgroundColor ??
                          colorScheme.surface,
                      width: 2,
                    ),
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 16,
                    minHeight: 16,
                  ),
                  child: Text(
                    notificationCount > 99
                        ? '99+'
                        : notificationCount.toString(),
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
      );
    }

    // Add custom actions if provided
    if (actions != null) {
      actionWidgets.addAll(actions!);
    }

    // Add padding to the last action
    if (actionWidgets.isNotEmpty) {
      actionWidgets.add(const SizedBox(width: 8));
    }

    return actionWidgets.isEmpty ? null : actionWidgets;
  }
}

/// Specialized app bar for authentication screens
class CustomAuthAppBar extends StatelessWidget implements PreferredSizeWidget {
  /// Whether to show back button
  final bool showBackButton;

  /// Callback when back button is pressed
  final VoidCallback? onBackPressed;

  /// Custom background color
  final Color? backgroundColor;

  const CustomAuthAppBar({
    super.key,
    this.showBackButton = true,
    this.onBackPressed,
    this.backgroundColor,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppBar(
      backgroundColor: backgroundColor ?? theme.appBarTheme.backgroundColor,
      elevation: 0,
      leading: showBackButton
          ? IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
              onPressed: onBackPressed ?? () => Navigator.of(context).pop(),
              tooltip: 'Back',
            )
          : null,
      automaticallyImplyLeading: false,
    );
  }
}
