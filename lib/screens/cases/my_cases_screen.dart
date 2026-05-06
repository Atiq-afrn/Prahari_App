import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../providers/dashboard_provider.dart';
import '../../widgets/case_list_item.dart';
import 'create_case_screen.dart';

class MyCasesScreen extends StatefulWidget {
  const MyCasesScreen({super.key});

  @override
  State<MyCasesScreen> createState() => _MyCasesScreenState();
}

class _MyCasesScreenState extends State<MyCasesScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Cases'),
        actions: [
          IconButton(icon: const Icon(Icons.filter_list), onPressed: () {}),
          IconButton(icon: const Icon(Icons.add), onPressed: () {}),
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
          return TabBarView(
            controller: _tabController,
            children: [
              _buildCasesList(dashboardData.recentCases), // Mock data for all tabs
              _buildCasesList(dashboardData.recentCases.where((c) => c['status'] == 'Open').toList()),
              _buildCasesList(dashboardData.recentCases.where((c) => c['status'] == 'In Progress').toList()),
              _buildCasesList(dashboardData.recentCases.where((c) => c['status'] == 'Closed').toList()),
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
      return const Center(child: Text('No cases found.'));
    }
    return ListView.builder(
      padding: const EdgeInsets.all(16.0),
      itemCount: cases.length,
      itemBuilder: (context, index) {
        return CaseListItem(caseData: cases[index]);
      },
    );
  }
}
