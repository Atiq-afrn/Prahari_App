import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class ChallanDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> challanData;

  const ChallanDetailsScreen({super.key, required this.challanData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Challan Details'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle('Challan Information'),
            _buildInfoCard([
              _buildInfoRow('Challan ID', challanData['id'] ?? 'N/A'),
              _buildInfoRow('Amount', 'Rs. ${challanData['amount']}'),
              _buildInfoRow('Date', challanData['date'] ?? 'N/A'),
              _buildInfoRow('Status', challanData['status'] ?? 'N/A', isStatus: true),
            ]),
            const SizedBox(height: 24),
            _buildSectionTitle('Associated Case Details'),
            _buildInfoCard([
              _buildInfoRow('Case ID', challanData['caseId'] ?? 'N/A'),
              _buildInfoRow('Case Title', 'Illegal Parking at MG Road'),
              _buildInfoRow('Violation Type', 'Traffic Rule Violation'),
              _buildInfoRow('Location', 'MG Road, Bangalore'),
            ]),
            const SizedBox(height: 24),
            _buildSectionTitle('Updated Details'),
            _buildInfoCard([
              const Text(
                'The case has been reviewed and the fine has been issued based on the photographic evidence collected at the site.',
                style: TextStyle(color: AppColors.textSecondary),
              ),
            ]),
            const SizedBox(height: 24),
            _buildSectionTitle('Payment Details'),
            _buildInfoCard([
              if (challanData['status'] == 'Paid') ...[
                _buildInfoRow('Transaction ID', 'TRX123456789'),
                _buildInfoRow('Payment Method', 'UPI (Google Pay)'),
                _buildInfoRow('Payment Date', '15 May 2024'),
                _buildInfoRow('Payment Status', 'Success', isStatus: true),
              ] else ...[
                const Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 8.0),
                    child: Text('No payment records found for this challan.', style: TextStyle(color: AppColors.textLight)),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Pay Now'),
                  ),
                ),
              ],
            ]),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0, left: 4.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: AppColors.primary,
        ),
      ),
    );
  }

  Widget _buildInfoCard(List<Widget> children) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: AppColors.border),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: children,
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, {bool isStatus = false}) {
    Color valueColor = AppColors.textPrimary;
    if (isStatus) {
      if (value == 'Paid' || value == 'Success') valueColor = AppColors.success;
      if (value == 'Pending') valueColor = AppColors.warning;
      if (value == 'Cancelled' || value == 'Failed') valueColor = AppColors.error;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: Text(label, style: const TextStyle(color: AppColors.textSecondary))),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: valueColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
