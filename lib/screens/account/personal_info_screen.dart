import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';

class PersonalInfoScreen extends StatefulWidget {
  const PersonalInfoScreen({super.key});

  @override
  State<PersonalInfoScreen> createState() => _PersonalInfoScreenState();
}

class _PersonalInfoScreenState extends State<PersonalInfoScreen> {
  final _nameController = TextEditingController(text: 'Ramesh Kumar');
  final _emailController = TextEditingController(text: 'ramesh.kumar@example.com');
  final _phoneController = TextEditingController(text: '+91 9876543210');
  final _permanentAddressController = TextEditingController(text: '123, Aadhaar Colony, New Delhi, India');
  final _currentAddressController = TextEditingController(text: '123, Prahari HQ, New Delhi, India');

  void _showReadOnlyMessage() {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Aadhaar data cannot be edited'),
        behavior: SnackBarBehavior.floating,
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _permanentAddressController.dispose();
    _currentAddressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Personal Information'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Center(
              child: Stack(
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.primary.withValues(alpha: 0.1),
                      border: Border.all(color: AppColors.primary, width: 2),
                    ),
                    child: const Icon(Icons.person, size: 60, color: AppColors.primary),
                  ),
                  // Positioned(
                  //   bottom: 0,
                  //   right: 0,
                  //   child: Container(
                  //     padding: const EdgeInsets.all(8),
                  //     decoration: const BoxDecoration(
                  //       color: AppColors.secondary,
                  //       shape: BoxShape.circle,
                  //     ),
                  //     child: const Icon(Icons.camera_alt, color: Colors.white, size: 20),
                  //   ),
                  // ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            CustomTextField(
              hintText: 'Full Name',
              controller: _nameController,
              prefixIcon: const Icon(Icons.person_outline),
              readOnly: true,
              onTap: _showReadOnlyMessage,
            ),
            const SizedBox(height: 20),
            CustomTextField(
              hintText: 'Email Address',
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              prefixIcon: const Icon(Icons.email_outlined),
              readOnly: true,
              onTap: _showReadOnlyMessage,
            ),
            const SizedBox(height: 20),
            CustomTextField(
              hintText: 'Phone Number',
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              prefixIcon: const Icon(Icons.phone_outlined),
              readOnly: true,
              onTap: _showReadOnlyMessage,
            ),
            const SizedBox(height: 20),
            CustomTextField(
              hintText: 'Permanent Address (from Aadhaar)',
              controller: _permanentAddressController,
              maxLines: 2,
              prefixIcon: const Icon(Icons.home_outlined),
              readOnly: true,
              onTap: _showReadOnlyMessage,
            ),
            const SizedBox(height: 20),
            CustomTextField(
              hintText: 'Current Address',
              controller: _currentAddressController,
              maxLines: 2,
              prefixIcon: const Icon(Icons.location_on_outlined),
            ),
            const SizedBox(height: 40),
            CustomButton(
              text: 'Save Changes',
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Personal Information Updated Successfully')),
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
