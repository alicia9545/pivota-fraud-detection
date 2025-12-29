import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_bottom_bar.dart';
import '../../widgets/custom_icon_widget.dart';
import './widgets/card_carousel_widget.dart';
import './widgets/spending_limit_widget.dart';
import './widgets/transaction_item_widget.dart';

/// My Cards Screen - Comprehensive card management and transaction monitoring
/// Displays user's cards in carousel, spending limits, and transaction history
class MyCardsScreen extends StatefulWidget {
  const MyCardsScreen({super.key});

  @override
  State<MyCardsScreen> createState() => _MyCardsScreenState();
}

class _MyCardsScreenState extends State<MyCardsScreen> {
  int _currentCardIndex = 0;
  bool _isRefreshing = false;

  // Mock data for user cards
  final List<Map<String, dynamic>> _userCards = [
    {
      "id": 1,
      "cardNumber": "**** **** **** 4829",
      "cardHolder": "JOHN ADEBAYO",
      "expiryDate": "12/26",
      "cvv": "***",
      "cardType": "MasterCard",
      "status": "active",
      "balance": "₦2,450,000.00",
      "cardColor": const Color(0xFF6B46C1),
      "gradientColors": [const Color(0xFF6B46C1), const Color(0xFF8B5CF6)],
    },
    {
      "id": 2,
      "cardNumber": "**** **** **** 7392",
      "cardHolder": "JOHN ADEBAYO",
      "expiryDate": "08/27",
      "cvv": "***",
      "cardType": "Visa",
      "status": "active",
      "balance": "₦1,850,000.00",
      "cardColor": const Color(0xFF1E293B),
      "gradientColors": [const Color(0xFF1E293B), const Color(0xFF334155)],
    },
    {
      "id": 3,
      "cardNumber": "**** **** **** 2156",
      "cardHolder": "JOHN ADEBAYO",
      "expiryDate": "03/25",
      "cvv": "***",
      "cardType": "MasterCard",
      "status": "blocked",
      "balance": "₦500,000.00",
      "cardColor": const Color(0xFFEF4444),
      "gradientColors": [const Color(0xFFEF4444), const Color(0xFFF87171)],
    },
  ];

  // Mock data for spending limits
  final Map<String, dynamic> _spendingLimit = {
    "monthlyLimit": 3000000.00,
    "currentSpending": 1850000.00,
    "currency": "₦",
    "month": "December 2025",
  };

  // Mock data for transactions
  final List<Map<String, dynamic>> _transactions = [
    {
      "id": 1,
      "category": "Shopping",
      "merchant": "Apple Store",
      "amount": "-₦450,000.00",
      "date": "2025-12-11",
      "time": "14:32",
      "icon": "shopping_bag",
      "iconColor": const Color(0xFF6B46C1),
      "isFavorite": false,
    },
    {
      "id": 2,
      "category": "Entertainment",
      "merchant": "Spotify Premium",
      "amount": "-₦2,500.00",
      "date": "2025-12-10",
      "time": "09:15",
      "icon": "music_note",
      "iconColor": const Color(0xFF10B981),
      "isFavorite": true,
    },
    {
      "id": 3,
      "category": "Transfer",
      "merchant": "Money Transfer",
      "amount": "-₦125,000.00",
      "date": "2025-12-09",
      "time": "16:45",
      "icon": "swap_horiz",
      "iconColor": const Color(0xFF8B5CF6),
      "isFavorite": false,
    },
    {
      "id": 4,
      "category": "Grocery",
      "merchant": "Shoprite",
      "amount": "-₦85,000.00",
      "date": "2025-12-08",
      "time": "11:20",
      "icon": "shopping_cart",
      "iconColor": const Color(0xFFF59E0B),
      "isFavorite": false,
    },
    {
      "id": 5,
      "category": "Shopping",
      "merchant": "Nike Store",
      "amount": "-₦180,000.00",
      "date": "2025-12-07",
      "time": "13:50",
      "icon": "shopping_bag",
      "iconColor": const Color(0xFF6B46C1),
      "isFavorite": false,
    },
    {
      "id": 6,
      "category": "Transfer",
      "merchant": "Received Payment",
      "amount": "+₦500,000.00",
      "date": "2025-12-06",
      "time": "10:30",
      "icon": "arrow_downward",
      "iconColor": const Color(0xFF10B981),
      "isFavorite": false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: CustomAppBar(
        title: 'My Cards',
        variant: AppBarVariant.standard,
        centerTitle: true,
        showNotificationBadge: true,
        notificationCount: 3,
        actions: [
          IconButton(
            icon: CustomIconWidget(
              iconName: 'add_card',
              color: theme.colorScheme.primary,
              size: 24,
            ),
            onPressed: _handleAddCard,
            tooltip: 'Add New Card',
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _handleRefresh,
        color: theme.colorScheme.primary,
        child: CustomScrollView(
          slivers: [
            // Card Carousel Section
            SliverToBoxAdapter(
              child: CardCarouselWidget(
                cards: _userCards,
                currentIndex: _currentCardIndex,
                onCardChanged: (index) {
                  setState(() {
                    _currentCardIndex = index;
                  });
                },
                onCardTap: _handleCardTap,
              ),
            ),

            // Spacing
            SliverToBoxAdapter(
              child: SizedBox(height: 3.h),
            ),

            // Spending Limit Section
            SliverToBoxAdapter(
              child: SpendingLimitWidget(
                monthlyLimit: _spendingLimit["monthlyLimit"] as double,
                currentSpending: _spendingLimit["currentSpending"] as double,
                currency: _spendingLimit["currency"] as String,
                month: _spendingLimit["month"] as String,
              ),
            ),

            // Spacing
            SliverToBoxAdapter(
              child: SizedBox(height: 3.h),
            ),

            // Transaction History Header
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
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
                      onPressed: _handleViewAllTransactions,
                      child: Text(
                        'View All',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Transaction List
            _transactions.isEmpty
                ? SliverFillRemaining(
                    child: _buildEmptyState(theme),
                  )
                : SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final transaction = _transactions[index];
                        return TransactionItemWidget(
                          transaction: transaction,
                          onDismissed: () => _handleDeleteTransaction(
                              transaction["id"] as int),
                          onFavoriteToggle: () =>
                              _handleToggleFavorite(transaction["id"] as int),
                          onReportIssue: () =>
                              _handleReportIssue(transaction["id"] as int),
                        );
                      },
                      childCount: _transactions.length,
                    ),
                  ),

            // Bottom padding
            SliverToBoxAdapter(
              child: SizedBox(height: 10.h),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomBar(
        currentItem: BottomNavItem.cards,
        onItemSelected: _handleBottomNavigation,
        homeBadgeCount: 2,
      ),
    );
  }

  Widget _buildEmptyState(ThemeData theme) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomIconWidget(
            iconName: 'receipt_long',
            size: 80,
            color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.3),
          ),
          SizedBox(height: 2.h),
          Text(
            'No Transactions Yet',
            style: theme.textTheme.titleLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          SizedBox(height: 1.h),
          Text(
            'Your transaction history will appear here',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Future<void> _handleRefresh() async {
    setState(() {
      _isRefreshing = true;
    });

    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    setState(() {
      _isRefreshing = false;
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Transactions updated'),
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
    }
  }

  void _handleAddCard() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildAddCardBottomSheet(),
    );
  }

  Widget _buildAddCardBottomSheet() {
    final theme = Theme.of(context);

    return Container(
      height: 40.h,
      decoration: BoxDecoration(
        color: theme.dialogBackgroundColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: EdgeInsets.all(4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 12.w,
              height: 0.5.h,
              decoration: BoxDecoration(
                color:
                    theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          SizedBox(height: 3.h),
          Text(
            'Add New Card',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            'Choose how you want to add your card',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          SizedBox(height: 3.h),
          _buildAddCardOption(
            theme,
            'Scan Card',
            'Use camera to scan your card',
            Icons.camera_alt_rounded,
            () => Navigator.pop(context),
          ),
          SizedBox(height: 2.h),
          _buildAddCardOption(
            theme,
            'Enter Manually',
            'Type in your card details',
            Icons.edit_rounded,
            () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  Widget _buildAddCardOption(
    ThemeData theme,
    String title,
    String subtitle,
    IconData icon,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: EdgeInsets.all(3.w),
        decoration: BoxDecoration(
          border: Border.all(
            color: theme.colorScheme.outline.withValues(alpha: 0.3),
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(2.w),
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: CustomIconWidget(
                iconName: icon
                    .toString()
                    .split('.')
                    .last
                    .replaceAll('IconData(U+', '')
                    .replaceAll(')', ''),
                size: 24,
                color: theme.colorScheme.primary,
              ),
            ),
            SizedBox(width: 3.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 0.5.h),
                  Text(
                    subtitle,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            CustomIconWidget(
              iconName: 'chevron_right',
              size: 24,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }

  void _handleCardTap(int cardId) {
    final card = _userCards.firstWhere((c) => (c["id"] as int) == cardId);

    showDialog(
      context: context,
      builder: (context) => _buildCardDetailsDialog(card),
    );
  }

  Widget _buildCardDetailsDialog(Map<String, dynamic> card) {
    final theme = Theme.of(context);
    final status = card["status"] as String;

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: EdgeInsets.all(4.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Card Details',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                IconButton(
                  icon: CustomIconWidget(
                    iconName: 'close',
                    size: 24,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            SizedBox(height: 2.h),
            _buildDetailRow(theme, 'Card Number', card["cardNumber"] as String),
            _buildDetailRow(theme, 'Card Holder', card["cardHolder"] as String),
            _buildDetailRow(theme, 'Expiry Date', card["expiryDate"] as String),
            _buildDetailRow(theme, 'Balance', card["balance"] as String),
            _buildDetailRow(
              theme,
              'Status',
              status == 'active'
                  ? 'Active'
                  : status == 'blocked'
                      ? 'Blocked'
                      : 'Expired',
              valueColor: status == 'active'
                  ? theme.colorScheme.primary
                  : status == 'blocked'
                      ? theme.colorScheme.error
                      : theme.colorScheme.onSurfaceVariant,
            ),
            SizedBox(height: 3.h),
            if (status == 'active')
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    _handleBlockCard(card["id"] as int);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.colorScheme.error,
                  ),
                  child: const Text('Block Card'),
                ),
              )
            else if (status == 'blocked')
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    _handleUnblockCard(card["id"] as int);
                  },
                  child: const Text('Unblock Card'),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(ThemeData theme, String label, String value,
      {Color? valueColor}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 1.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          Text(
            value,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: valueColor ?? theme.colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }

  void _handleBlockCard(int cardId) {
    setState(() {
      final cardIndex =
          _userCards.indexWhere((c) => (c["id"] as int) == cardId);
      if (cardIndex != -1) {
        _userCards[cardIndex]["status"] = "blocked";
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Card blocked successfully'),
        backgroundColor: Theme.of(context).colorScheme.error,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  void _handleUnblockCard(int cardId) {
    setState(() {
      final cardIndex =
          _userCards.indexWhere((c) => (c["id"] as int) == cardId);
      if (cardIndex != -1) {
        _userCards[cardIndex]["status"] = "active";
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Card unblocked successfully'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  void _handleDeleteTransaction(int transactionId) {
    setState(() {
      _transactions.removeWhere((t) => (t["id"] as int) == transactionId);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Transaction deleted'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            // Restore transaction logic would go here
          },
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  void _handleToggleFavorite(int transactionId) {
    setState(() {
      final transactionIndex =
          _transactions.indexWhere((t) => (t["id"] as int) == transactionId);
      if (transactionIndex != -1) {
        _transactions[transactionIndex]["isFavorite"] =
            !(_transactions[transactionIndex]["isFavorite"] as bool);
      }
    });
  }

  void _handleReportIssue(int transactionId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Report Issue'),
        content: const Text(
            'Are you sure you want to report an issue with this transaction?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('Issue reported successfully'),
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              );
            },
            child: const Text('Report'),
          ),
        ],
      ),
    );
  }

  void _handleViewAllTransactions() {
    // Navigate to full transaction history screen
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('View all transactions feature coming soon'),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  void _handleBottomNavigation(BottomNavItem item) {
    switch (item) {
      case BottomNavItem.home:
        Navigator.pushReplacementNamed(context, '/home-screen');
        break;
      case BottomNavItem.cards:
        // Already on cards screen
        break;
      case BottomNavItem.statistics:
        Navigator.pushReplacementNamed(context, '/statistics-screen');
        break;
      case BottomNavItem.settings:
        // Settings screen not available in routes
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Settings screen coming soon'),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
        break;
    }
  }
}
