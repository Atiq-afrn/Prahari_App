import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final _oldPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  double _passwordStrength = 0;

  @override
  void initState() {
    super.initState();
    _newPasswordController.addListener(_updatePasswordStrength);
  }

  void _updatePasswordStrength() {
    final pass = _newPasswordController.text;
    double strength = 0;
    if (pass.length > 5) strength += 0.3;
    if (pass.contains(RegExp(r'[A-Z]'))) strength += 0.3;
    if (pass.contains(RegExp(r'[0-9]'))) strength += 0.2;
    if (pass.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) strength += 0.2;
    setState(() {
      _passwordStrength = strength;
    });
  }

  @override
  void dispose() {
    _oldPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Color _getStrengthColor() {
    if (_passwordStrength <= 0.3) return AppColors.error;
    if (_passwordStrength <= 0.6) return AppColors.warning;
    return AppColors.success;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Change Password'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Your password must be at least 6 characters and should include a combination of numbers, letters and special characters (!@\$%).',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 32),
            CustomTextField(
              hintText: 'Current Password',
              controller: _oldPasswordController,
              isPassword: true,
              prefixIcon: const Icon(Icons.lock_outline),
            ),
            const SizedBox(height: 24),
            CustomTextField(
              hintText: 'New Password',
              controller: _newPasswordController,
              isPassword: true,
              prefixIcon: const Icon(Icons.lock_reset_outlined),
            ),
            const SizedBox(height: 12),
            if (_newPasswordController.text.isNotEmpty) ...[
              LinearProgressIndicator(
                value: _passwordStrength,
                backgroundColor: AppColors.border,
                color: _getStrengthColor(),
                minHeight: 6,
                borderRadius: BorderRadius.circular(3),
              ),
              const SizedBox(height: 8),
              Text(
                _passwordStrength <= 0.3 ? 'Weak' : _passwordStrength <= 0.6 ? 'Medium' : 'Strong',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(color: _getStrengthColor(), fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
            ],
            CustomTextField(
              hintText: 'Confirm New Password',
              controller: _confirmPasswordController,
              isPassword: true,
              prefixIcon: const Icon(Icons.lock_outline),
            ),
            const SizedBox(height: 40),
            CustomButton(
              text: 'Update Password',
              onPressed: () {
                if (_newPasswordController.text != _confirmPasswordController.text) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Passwords do not match')),
                  );
                  return;
                }
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Password changed successfully')),
                );
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
