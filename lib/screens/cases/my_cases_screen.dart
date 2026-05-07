import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../core/constants/app_colors.dart';
import '../../providers/dashboard_provider.dart';
import '../../widgets/case_list_item.dart';
import '../../widgets/month_year_filter_dialog.dart';
import 'case_details_screen.dart';
import 'create_case_screen.dart';

class MyCasesScreen extends StatefulWidget {
  const MyCasesScreen({super.key});

  @override
  State<MyCasesScreen> createState() => _MyCasesScreenState();
}

class _MyCasesScreenState extends State<MyCasesScreen> with SingleTickerProviderStateMixin {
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
      // Date format in mock: "12 May 2024"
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
        title: const Text('My Cases'),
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
            Tab(text: 'All (128)'),
            Tab(text: 'Open (45)'),
            Tab(text: 'In Progress (50)'),
            Tab(text: 'Closed (33)'),
          ],
        ),
      ),
      body: Consumer<DashboardProvider>(
        builder: (context, dashboardData, child) {
          final filteredCases = dashboardData.recentCases.where((c) => _matchesFilter(c['date'])).toList();

          return TabBarView(
            controller: _tabController,
            children: [
              _buildCasesList(filteredCases),
              _buildCasesList(filteredCases.where((c) => c['status'] == 'Open').toList()),
              _buildCasesList(filteredCases.where((c) => c['status'] == 'In Progress').toList()),
              _buildCasesList(filteredCases.where((c) => c['status'] == 'Closed').toList()),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const CreateCaseScreen()),
          );
        },
        backgroundColor: AppColors.primary,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('Create New Case', style: TextStyle(color: Colors.white)),
      ),
    );
  }

  Widget _buildCasesList(List<Map<String, dynamic>> cases) {
    if (cases.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.search_off, size: 64, color: AppColors.textLight),
            const SizedBox(height: 16),
            Text(
              'No cases found for the selected period.',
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
      itemCount: cases.length,
      itemBuilder: (context, index) {
        return CaseListItem(
          caseData: cases[index],
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => CaseDetailsScreen(caseData: cases[index]),
              ),
            );
          },
        );
      },
    );
  }
}
