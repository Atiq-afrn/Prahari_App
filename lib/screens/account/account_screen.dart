import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../providers/auth_provider.dart';
import 'about_us_screen.dart';
import 'change_password_screen.dart';
import 'help_support_screen.dart';
import 'language_screen.dart';
import 'personal_info_screen.dart';
import '../splash/splash_screen.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Account'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: AppColors.primaryGradient,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.22),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: const CircleAvatar(
                radius: 50,
                backgroundColor: Colors.white,
                child: Icon(Icons.person, size: 58, color: AppColors.primary),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Ramesh Kumar',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 4),
            Text(
              'Prahari ID: PR12345',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            Text(
              'ramesh@gmail.com',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 32),
            _buildSection(
              context,
              title: 'Personal Information',
              icon: Icons.person_outline,
              onTap: () => _open(context, const PersonalInfoScreen()),
            ),
            _buildSection(
              context,
              title: 'Add  Bank Details',
              icon: Icons.account_balance,
              onTap: () => _open(context, const BankDetailsScreen()),
            ),
            const SizedBox(height: 24),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'App Settings',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(color: AppColors.textSecondary),
              ),
            ),
            const SizedBox(height: 8),
            _buildSection(
              context,
              title: 'Language',
              icon: Icons.language,
              trailing: const Text('English'),
              onTap: () => _open(context, const LanguageScreen()),
            ),
            _buildSection(
              context,
              title: 'Notifications',
              icon: Icons.notifications_outlined,
              trailing: const Text('On'),
              onTap: () {},
            ),
            const SizedBox(height: 24),
            _buildSection(
              context,
              title: 'Help & Support',
              icon: Icons.help_outline,
              onTap: () => _open(context, const HelpSupportScreen()),
            ),
            _buildSection(
              context,
              title: 'About Us',
              icon: Icons.info_outline,
              onTap: () => _open(context, const AboutUsScreen()),
            ),
            const SizedBox(height: 48),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.error,
                  side: const BorderSide(color: AppColors.error),
                ),
                onPressed: () async {
                  await Provider.of<AuthProvider>(context, listen: false).logout();
                  if (context.mounted) {
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(builder: (_) => const SplashScreen()),
                      (route) => false,
                    );
                  }
                },
                child: const Text('Logout'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _open(BuildContext context, Widget screen) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));
  }

  Widget _buildSection(BuildContext context, {required String title, required IconData icon, Widget? trailing, required VoidCallback onTap}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        shadowColor: const Color(0xFF0F172A).withValues(alpha: 0.06),
        elevation: 4,
        child: ListTile(
          leading: Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.primary),
          ),
          title: Text(title, style: Theme.of(context).textTheme.titleMedium),
          trailing: trailing ?? const Icon(Icons.chevron_right, color: AppColors.textSecondary),
          onTap: onTap,
        ),
      ),
    );
  }
}
