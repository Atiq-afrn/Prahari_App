import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../widgets/custom_button.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  static const _faqs = [
    {
      'question': 'How do I create a new case?',
      'answer': 'Open My Cases, tap Create New Case, add the location, description, and supporting photos, then submit it for review.',
    },
    {
      'question': 'When are challans approved?',
      'answer': 'Submitted challans are reviewed by the admin team. You can track their current status from the Challans tab.',
    },
    {
      'question': 'How do withdrawals work?',
      'answer': 'Withdrawal requests are checked by the admin team before the approved amount is transferred to the selected bank account.',
    },
    {
      'question': 'Can I update my phone number?',
      'answer': 'Yes. Go to Personal Information from My Account and update your phone number and address details.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Help & Support')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('FAQs', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 16),
            ..._faqs.map(
              (faq) => Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ExpansionTile(
                  tilePadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 4),
                  childrenPadding: const EdgeInsets.fromLTRB(18, 0, 18, 18),
                  title: Text(faq['question']!, style: Theme.of(context).textTheme.titleMedium),
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(faq['answer']!, style: Theme.of(context).textTheme.bodyMedium),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text('Contact Us', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 16),
            CustomButton(
              text: 'Email Support',
              icon: Icons.email_outlined,
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Opening email support')),
                );
              },
            ),
            const SizedBox(height: 12),
            CustomButton(
              text: 'Call Support',
              icon: Icons.call_outlined,
              isOutlined: true,
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Calling Prahari support')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
