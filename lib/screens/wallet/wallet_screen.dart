import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../widgets/custom_button.dart';
import 'withdrawal_request_screen.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  final List<Map<String, dynamic>> _transactions = const [
    {'date': '15 May 2024', 'title': 'Challan Payment (CHL98765)', 'amount': 500.00, 'isCredit': true},
    {'date': '14 May 2024', 'title': 'Challan Payment (CHL98763)', 'amount': 750.00, 'isCredit': true},
    {'date': '13 May 2024', 'title': 'Withdrawal Request', 'amount': 2000.00, 'isCredit': false, 'status': 'Pending'},
    {'date': '10 May 2024', 'title': 'Challan Payment (CHL98760)', 'amount': 1250.00, 'isCredit': true},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Wallet')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.22),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 54,
                    height: 54,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(Icons.account_balance_wallet, color: Colors.white, size: 30),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Available Balance',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white70),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Rs. 5,680.00',
                          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            Text(
              'Transactions',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 16),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _transactions.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final tx = _transactions[index];
                final isCredit = tx['isCredit'] as bool;

                return Material(
                  color: AppColors.surface,
                  elevation: 3,
                  shadowColor: AppColors.shadow.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(18),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    leading: CircleAvatar(
                      backgroundColor: (isCredit ? AppColors.success : AppColors.error).withValues(alpha: 0.1),
                      child: Icon(
                        isCredit ? Icons.south_west : Icons.north_east,
                        color: isCredit ? AppColors.success : AppColors.error,
                      ),
                    ),
                    title: Text(tx['title'], style: Theme.of(context).textTheme.titleMedium),
                    subtitle: Text(tx['date'], style: Theme.of(context).textTheme.bodySmall),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '${isCredit ? '+' : '-'} Rs. ${tx['amount']}',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: isCredit ? AppColors.success : AppColors.error,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        if (tx['status'] != null)
                          Text(
                            tx['status'],
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.warning),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: CustomButton(
            text: 'Request Withdrawal',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const WithdrawalRequestScreen()),
              );
            },
          ),
        ),
      ),
    );
  }
}
