import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../providers/auth_provider.dart';
import '../../providers/dashboard_provider.dart';
import '../../providers/navigation_provider.dart';
import '../../widgets/case_list_item.dart';
import '../../widgets/challan_list_item.dart';
import '../../widgets/metric_card.dart';
import '../notifications/notification_screen.dart';
import '../splash/splash_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DashboardProvider>().fetchDashboardData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const NotificationScreen()),
              );
            },
          ),
        ],
      ),

      /// 🔹 CLEAN DRAWER
      drawer: Drawer(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(16, 40, 16, 16),
              decoration: const BoxDecoration(
                gradient: AppColors.primaryGradient,
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 26,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, color: AppColors.primary),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Ramesh Kumar",
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(color: Colors.white)),
                      const SizedBox(height: 2),
                      Text("PR12345",
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(color: Colors.white70)),
                    ],
                  )
                ],
              ),
            ),

            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Home'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Settings'),
              onTap: () => Navigator.pop(context),
            ),

            const Spacer(),

            ListTile(
              leading: const Icon(Icons.logout, color: AppColors.error),
              title: const Text('Logout',
                  style: TextStyle(color: AppColors.error)),
              onTap: () async {
                await context.read<AuthProvider>().logout();
                if (context.mounted) {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const SplashScreen()),
                        (route) => false,
                  );
                }
              },
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),

      body: Consumer<DashboardProvider>(
        builder: (context, data, _) {
          if (data.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return RefreshIndicator(
            onRefresh: data.fetchDashboardData,
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// 🔥 COMPACT METRICS
                  _MetricStrip(
                    cards: [
                      _MetricCardData(
                        title: 'Cases',
                        value: data.totalCases.toString(),
                        icon: Icons.gavel,
                        gradient: AppColors.primaryGradient,
                      ),
                      _MetricCardData(
                        title: 'Challans',
                        value: data.totalChallans.toString(),
                        icon: Icons.receipt_long,
                        gradient: AppColors.secondaryGradient,
                      ),
                      _MetricCardData(
                        title: 'Earnings',
                        value: '₹${data.totalEarnings.toStringAsFixed(0)}',
                        icon: Icons.account_balance_wallet,
                        gradient: AppColors.successGradient,
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  /// CASES
                  _SectionHeader(
                    title: 'Recent Cases',
                    onViewAll: () =>
                        context.read<NavigationProvider>().setIndex(1),
                  ),
                  const SizedBox(height: 6),

                  ...data.recentCases
                      .take(3)
                      .map((e) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: CaseListItem(caseData: e),
                  )),

                  const SizedBox(height: 14),

                  /// CHALLANS
                  _SectionHeader(
                    title: 'Recent Challans',
                    onViewAll: () =>
                        context.read<NavigationProvider>().setIndex(2),
                  ),
                  const SizedBox(height: 6),

                  ...data.recentChallans
                      .take(3)
                      .map((e) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: ChallanListItem(challanData: e),
                  )),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback onViewAll;

  const _SectionHeader({required this.title, required this.onViewAll});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title,
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.w700)),
        TextButton(
          onPressed: onViewAll,
          child: const Text("View All"),
        )
      ],
    );
  }
}

class _MetricStrip extends StatelessWidget {
  final List<_MetricCardData> cards;

  const _MetricStrip({required this.cards});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        height: 150, // 👈 reduced height
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: cards.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final c = cards[index];
          return SizedBox(
            width: 150, // 👈 compact width
            child: MetricCard(
              title: c.title,
              value: c.value,
              icon: c.icon,
              gradient: c.gradient,
            ),
          );
        },
      ),
    );
  }
}

class _MetricCardData {
  final String title;
  final String value;
  final IconData icon;
  final LinearGradient gradient;

  const _MetricCardData({
    required this.title,
    required this.value,
    required this.icon,
    required this.gradient,
  });
}