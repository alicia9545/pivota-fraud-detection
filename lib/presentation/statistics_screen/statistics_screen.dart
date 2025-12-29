import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_bottom_bar.dart';
import '../../widgets/custom_icon_widget.dart';
import './widgets/balance_overview_card.dart';
import './widgets/category_transactions_list.dart';
import './widgets/spending_categories_section.dart';
import './widgets/spending_trends_graph.dart';
import './widgets/time_period_selector.dart';

/// Statistics Screen - Comprehensive spending analytics and financial insights
class StatisticsScreen extends StatefulWidget {
  const StatisticsScreen({super.key});

  @override
  State<StatisticsScreen> createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends State<StatisticsScreen> {
  String _selectedPeriod = 'Month';
  Map<String, dynamic>? _selectedCategory;
  bool _isRefreshing = false;

  // Mock data for spending trends
  final Map<String, List<Map<String, dynamic>>> _spendingDataByPeriod = {
    'Week': [
      {'label': 'Mon', 'amount': 15000},
      {'label': 'Tue', 'amount': 25000},
      {'label': 'Wed', 'amount': 18000},
      {'label': 'Thu', 'amount': 32000},
      {'label': 'Fri', 'amount': 28000},
      {'label': 'Sat', 'amount': 45000},
      {'label': 'Sun', 'amount': 22000},
    ],
    'Month': [
      {'label': 'Week 1', 'amount': 45000},
      {'label': 'Week 2', 'amount': 62000},
      {'label': 'Week 3', 'amount': 55000},
      {'label': 'Week 4', 'amount': 78000},
    ],
    'Year': [
      {'label': 'Jan', 'amount': 180000},
      {'label': 'Feb', 'amount': 220000},
      {'label': 'Mar', 'amount': 195000},
      {'label': 'Apr', 'amount': 240000},
      {'label': 'May', 'amount': 265000},
      {'label': 'Jun', 'amount': 230000},
      {'label': 'Jul', 'amount': 285000},
      {'label': 'Aug', 'amount': 270000},
      {'label': 'Sep', 'amount': 295000},
      {'label': 'Oct', 'amount': 310000},
      {'label': 'Nov', 'amount': 285000},
      {'label': 'Dec', 'amount': 320000},
    ],
  };

  // Mock data for spending categories
  final List<Map<String, dynamic>> _categories = [
    {
      'name': 'Groceries',
      'icon': 'shopping_cart',
      'percentage': 32,
      'transactions': [
        {
          'merchant': 'ShopRite',
          'date': '10 Dec 2025',
          'amount': '15,500',
          'icon': 'shopping_bag'
        },
        {
          'merchant': 'Spar',
          'date': '08 Dec 2025',
          'amount': '22,300',
          'icon': 'shopping_bag'
        },
        {
          'merchant': 'Market Square',
          'date': '05 Dec 2025',
          'amount': '8,750',
          'icon': 'shopping_bag'
        },
      ],
    },
    {
      'name': 'Entertainment',
      'icon': 'movie',
      'percentage': 18,
      'transactions': [
        {
          'merchant': 'Netflix',
          'date': '09 Dec 2025',
          'amount': '5,500',
          'icon': 'play_circle'
        },
        {
          'merchant': 'Spotify',
          'date': '07 Dec 2025',
          'amount': '2,900',
          'icon': 'music_note'
        },
        {
          'merchant': 'Cinema',
          'date': '03 Dec 2025',
          'amount': '12,000',
          'icon': 'movie'
        },
      ],
    },
    {
      'name': 'Transfers',
      'icon': 'swap_horiz',
      'percentage': 25,
      'transactions': [
        {
          'merchant': 'John Doe',
          'date': '11 Dec 2025',
          'amount': '50,000',
          'icon': 'person'
        },
        {
          'merchant': 'Jane Smith',
          'date': '06 Dec 2025',
          'amount': '25,000',
          'icon': 'person'
        },
        {
          'merchant': 'Mike Johnson',
          'date': '02 Dec 2025',
          'amount': '15,000',
          'icon': 'person'
        },
      ],
    },
    {
      'name': 'Bills',
      'icon': 'receipt_long',
      'percentage': 15,
      'transactions': [
        {
          'merchant': 'EKEDC',
          'date': '10 Dec 2025',
          'amount': '18,500',
          'icon': 'bolt'
        },
        {
          'merchant': 'MTN',
          'date': '05 Dec 2025',
          'amount': '5,000',
          'icon': 'phone'
        },
        {
          'merchant': 'DSTV',
          'date': '01 Dec 2025',
          'amount': '12,000',
          'icon': 'tv'
        },
      ],
    },
    {
      'name': 'Transport',
      'icon': 'directions_car',
      'percentage': 10,
      'transactions': [
        {
          'merchant': 'Uber',
          'date': '11 Dec 2025',
          'amount': '3,500',
          'icon': 'local_taxi'
        },
        {
          'merchant': 'Bolt',
          'date': '09 Dec 2025',
          'amount': '2,800',
          'icon': 'local_taxi'
        },
        {
          'merchant': 'Fuel Station',
          'date': '04 Dec 2025',
          'amount': '15,000',
          'icon': 'local_gas_station'
        },
      ],
    },
  ];

  Future<void> _handleRefresh() async {
    setState(() => _isRefreshing = true);
    await Future.delayed(const Duration(seconds: 2));
    setState(() => _isRefreshing = false);
  }

  void _handleCategoryTap(Map<String, dynamic> category) {
    setState(() {
      _selectedCategory = category;
    });
  }

  void _handleExportReport() {
    final theme = Theme.of(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Spending report exported successfully',
          style: theme.snackBarTheme.contentTextStyle,
        ),
        backgroundColor: theme.snackBarTheme.backgroundColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final currentSpendingData = _spendingDataByPeriod[_selectedPeriod] ?? [];

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: CustomAppBar(
        title: 'Statistics',
        variant: AppBarVariant.standard,
        centerTitle: true,
        actions: [
          IconButton(
            icon: CustomIconWidget(
              iconName: 'share',
              color: theme.appBarTheme.foregroundColor ??
                  theme.colorScheme.onSurface,
              size: 24,
            ),
            onPressed: _handleExportReport,
            tooltip: 'Export Report',
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _handleRefresh,
        color: theme.colorScheme.primary,
        child: _isRefreshing
            ? Center(
                child: CircularProgressIndicator(
                  color: theme.colorScheme.primary,
                ),
              )
            : SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BalanceOverviewCard(
                      balance: '485,250.00',
                      currency: '₦',
                    ),
                    TimePeriodSelector(
                      selectedPeriod: _selectedPeriod,
                      onPeriodChanged: (period) {
                        setState(() {
                          _selectedPeriod = period;
                        });
                      },
                    ),
                    SpendingTrendsGraph(
                      spendingData: currentSpendingData,
                      period: _selectedPeriod,
                    ),
                    SpendingCategoriesSection(
                      categories: _categories,
                      onCategoryTap: _handleCategoryTap,
                    ),
                    if (_selectedCategory != null)
                      CategoryTransactionsList(
                        transactions:
                            (_selectedCategory!['transactions'] as List)
                                .cast<Map<String, dynamic>>(),
                        categoryName: _selectedCategory!['name'] as String,
                      ),
                    SizedBox(height: 10.h),
                  ],
                ),
              ),
      ),
      bottomNavigationBar: CustomBottomBar(
        currentItem: BottomNavItem.statistics,
        onItemSelected: (item) {
          // Navigation handled by CustomBottomBar internally
        },
      ),
    );
  }
}
