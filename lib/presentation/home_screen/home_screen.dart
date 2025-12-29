import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/app_export.dart';
import '../../../../widgets/custom_app_bar.dart';
import '../../../../widgets/custom_bottom_bar.dart';
import '../../../../widgets/custom_icon_widget.dart';
import '../../widgets/balance_card_widget.dart';
import '../../widgets/quick_actions_widget.dart';
import '../../widgets/recent_transactions_widget.dart';

/// Home Screen - Primary banking dashboard
/// Provides account overview and essential financial actions
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isBalanceVisible = true;
  bool _isRefreshing = false;
  final ScrollController _scrollController = ScrollController();

  // Mock user data
  final Map<String, dynamic> _userData = {
    "name": "Adebayo Johnson",
    "avatar":
        "https://img.rocket.new/generatedImages/rocket_gen_img_1674f7337-1763292472622.png",
    "semanticLabel":
        "Profile photo of a young Nigerian man with short black hair wearing a blue shirt",
    "balance": 2847500.00,
    "lastUpdated": DateTime.now(),
  };

  // Mock recent transactions
  final List<Map<String, dynamic>> _recentTransactions = [
    {
      "id": "txn_001",
      "merchant": "Apple Store",
      "category": "Shopping",
      "icon": "shopping_bag",
      "iconColor": Color(0xFF6B46C1),
      "amount": -45000.00,
      "timestamp": DateTime.now().subtract(Duration(hours: 2)),
      "status": "completed",
    },
    {
      "id": "txn_002",
      "merchant": "Spotify Premium",
      "category": "Entertainment",
      "icon": "music_note",
      "iconColor": Color(0xFF10B981),
      "amount": -1200.00,
      "timestamp": DateTime.now().subtract(Duration(hours: 5)),
      "status": "completed",
    },
    {
      "id": "txn_003",
      "merchant": "Money Transfer",
      "category": "Transfer",
      "icon": "swap_horiz",
      "iconColor": Color(0xFF8B5CF6),
      "amount": -150000.00,
      "timestamp": DateTime.now().subtract(Duration(days: 1)),
      "status": "completed",
    },
    {
      "id": "txn_004",
      "merchant": "Shoprite Grocery",
      "category": "Grocery",
      "icon": "shopping_cart",
      "iconColor": Color(0xFFF59E0B),
      "amount": -28500.00,
      "timestamp": DateTime.now().subtract(Duration(days: 1, hours: 3)),
      "status": "completed",
    },
    {
      "id": "txn_005",
      "merchant": "Salary Credit",
      "category": "Income",
      "icon": "account_balance_wallet",
      "iconColor": Color(0xFF10B981),
      "amount": 500000.00,
      "timestamp": DateTime.now().subtract(Duration(days: 2)),
      "status": "completed",
    },
  ];

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _handleRefresh() async {
    setState(() => _isRefreshing = true);

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _isRefreshing = false;
      _userData["lastUpdated"] = DateTime.now();
    });
  }

  void _toggleBalanceVisibility() {
    setState(() => _isBalanceVisible = !_isBalanceVisible);
  }

  void _handleQuickAction(String action) {
    switch (action) {
      case 'send':
        // Navigate to send money screen (not implemented)
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Send Money feature - Coming soon'),
            behavior: SnackBarBehavior.floating,
          ),
        );
        break;
      case 'request':
        // Navigate to request money screen (not implemented)
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Request Money feature - Coming soon'),
            behavior: SnackBarBehavior.floating,
          ),
        );
        break;
      case 'split':
        // Navigate to split bill screen (not implemented)
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Split Bill feature - Coming soon'),
            behavior: SnackBarBehavior.floating,
          ),
        );
        break;
    }
  }

  void _handleTransactionTap(Map<String, dynamic> transaction) {
    // Show transaction details (not implemented)
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Transaction details for ${transaction["merchant"]}'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final firstName = (_userData["name"] as String).split(' ').first;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: CustomAppBar(
        variant: AppBarVariant.withProfile,
        profileImageUrl: _userData["avatar"] as String,
        profileName: firstName,
        showNotificationBadge: true,
        notificationCount: 3,
        centerTitle: false,
      ),
      body: RefreshIndicator(
        onRefresh: _handleRefresh,
        child: CustomScrollView(
          controller: _scrollController,
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Balance Card Section
                  Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                    child: BalanceCardWidget(
                      balance: _userData["balance"] as double,
                      isVisible: _isBalanceVisible,
                      onToggleVisibility: _toggleBalanceVisibility,
                      lastUpdated: _userData["lastUpdated"] as DateTime,
                    ),
                  ),

                  // Quick Actions Section
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4.w),
                    child: QuickActionsWidget(
                      onActionTap: _handleQuickAction,
                    ),
                  ),

                  SizedBox(height: 3.h),

                  // Recent Transactions Header
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Recent Transactions',
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            // Navigate to all transactions (not implemented)
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content:
                                    Text('View all transactions - Coming soon'),
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                          },
                          child: Text(
                            'See All',
                            style: theme.textTheme.labelLarge?.copyWith(
                              color: theme.colorScheme.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 1.h),
                ],
              ),
            ),

            // Recent Transactions List
            _recentTransactions.isEmpty
                ? SliverFillRemaining(
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomIconWidget(
                            iconName: 'receipt_long',
                            size: 64,
                            color: theme.colorScheme.onSurfaceVariant
                                .withValues(alpha: 0.3),
                          ),
                          SizedBox(height: 2.h),
                          Text(
                            'No transactions yet',
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                          SizedBox(height: 1.h),
                          Text(
                            'Start your first transaction',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant
                                  .withValues(alpha: 0.7),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                : SliverPadding(
                    padding: EdgeInsets.symmetric(horizontal: 4.w),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final transaction = _recentTransactions[index];
                          return RecentTransactionsWidget(
                            transaction: transaction,
                            onTap: () => _handleTransactionTap(transaction),
                          );
                        },
                        childCount: _recentTransactions.length,
                      ),
                    ),
                  ),

            // Bottom padding for last item
            SliverToBoxAdapter(
              child: SizedBox(height: 10.h),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomBar(
        currentItem: BottomNavItem.home,
        onItemSelected: (item) {
          // Handle navigation
          final routePath = _getRouteForItem(item);
          if (routePath != null && routePath != '/home-screen') {
            Navigator.pushReplacementNamed(context, routePath);
          }
        },
        homeBadgeCount: 0,
        cardsBadgeCount: 0,
        statisticsBadgeCount: 0,
        settingsBadgeCount: 0,
      ),
    );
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
        return null;
    }
    return null;
  }
}
