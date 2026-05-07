import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../providers/dashboard_provider.dart';
import '../../widgets/challan_list_item.dart';
import '../../widgets/month_year_filter_dialog.dart';
import 'challan_details_screen.dart';

class MyChallansScreen extends StatefulWidget {
  const MyChallansScreen({super.key});

  @override
  State<MyChallansScreen> createState() => _MyChallansScreenState();
}

class _MyChallansScreenState extends State<MyChallansScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int? selectedMonth;
  int? selectedYear;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  bool _matchesFilter(String? dateStr) {
    if (selectedMonth == null || selectedYear == null) return true;
    if (dateStr == null) return false;

    try {
      // Date format in mock: "15 May 2024"
      DateTime date = DateFormat('dd MMM yyyy').parse(dateStr);
      return date.month == selectedMonth && date.year == selectedYear;
    } catch (e) {
      return false;
    }
  }

  void _showFilterDialog() async {
    final result = await showDialog<Map<String, int>>(
      context: context,
      builder: (context) => MonthYearFilterDialog(
        initialMonth: selectedMonth ?? DateTime.now().month,
        initialYear: selectedYear ?? DateTime.now().year,
      ),
    );

    if (result != null) {
      setState(() {
        selectedMonth = result['month'];
        selectedYear = result['year'];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Challans'),
        actions: [
          if (selectedMonth != null)
            IconButton(
              icon: const Icon(Icons.filter_list_off),
              onPressed: () {
                setState(() {
                  selectedMonth = null;
                  selectedYear = null;
                });
              },
              tooltip: 'Clear Filter',
            ),
          IconButton(
            icon: Icon(Icons.filter_list, color: selectedMonth != null ? AppColors.primary : null),
            onPressed: _showFilterDialog,
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColors.primary,
          unselectedLabelColor: AppColors.textSecondary,
          indicatorColor: AppColors.primary,
          isScrollable: true,
          tabs: const [
            Tab(text: 'All (245)'),
            Tab(text: 'Pending (60)'),
            Tab(text: 'Paid (150)'),
            Tab(text: 'Cancelled (35)'),
          ],
        ),
      ),
      body: Consumer<DashboardProvider>(
        builder: (context, dashboardData, child) {
          final filteredChallans = dashboardData.recentChallans.where((c) => _matchesFilter(c['date'])).toList();

          return TabBarView(
            controller: _tabController,
            children: [
              _buildChallansList(filteredChallans),
              _buildChallansList(filteredChallans.where((c) => c['status'] == 'Pending').toList()),
              _buildChallansList(filteredChallans.where((c) => c['status'] == 'Paid').toList()),
              _buildChallansList(filteredChallans.where((c) => c['status'] == 'Cancelled').toList()),
            ],
          );
        },
      ),
    );
  }

  Widget _buildChallansList(List<Map<String, dynamic>> challans) {
    if (challans.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.search_off, size: 64, color: AppColors.textLight),
            const SizedBox(height: 16),
            const Text(
              'No challans found for the selected period.',
              style: TextStyle(color: AppColors.textSecondary),
            ),
            if (selectedMonth != null)
              TextButton(
                onPressed: () {
                  setState(() {
                    selectedMonth = null;
                    selectedYear = null;
                  });
                },
                child: const Text('Clear Filter'),
              ),
          ],
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.all(16.0),
      itemCount: challans.length,
      itemBuilder: (context, index) {
        return ChallanListItem(
          challanData: challans[index],
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => ChallanDetailsScreen(challanData: challans[index]),
              ),
            );
          },
        );
      },
    );
  }
}
