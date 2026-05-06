import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../providers/dashboard_provider.dart';
import '../../widgets/challan_list_item.dart';

class MyChallansScreen extends StatefulWidget {
  const MyChallansScreen({super.key});

  @override
  State<MyChallansScreen> createState() => _MyChallansScreenState();
}

class _MyChallansScreenState extends State<MyChallansScreen> with SingleTickerProviderStateMixin {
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
        title: const Text('My Challans'),
        actions: [
          IconButton(icon: const Icon(Icons.filter_list), onPressed: () {}),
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
          return TabBarView(
            controller: _tabController,
            children: [
              _buildChallansList(dashboardData.recentChallans), // Mock data
              _buildChallansList(dashboardData.recentChallans.where((c) => c['status'] == 'Pending').toList()),
              _buildChallansList(dashboardData.recentChallans.where((c) => c['status'] == 'Paid').toList()),
              _buildChallansList(dashboardData.recentChallans.where((c) => c['status'] == 'Cancelled').toList()),
            ],
          );
        },
      ),
    );
  }

  Widget _buildChallansList(List<Map<String, dynamic>> challans) {
    if (challans.isEmpty) {
      return const Center(child: Text('No challans found.'));
    }
    return ListView.builder(
      padding: const EdgeInsets.all(16.0),
      itemCount: challans.length,
      itemBuilder: (context, index) {
        return ChallanListItem(challanData: challans[index]);
      },
    );
  }
}
