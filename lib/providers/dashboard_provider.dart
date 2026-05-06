import 'package:flutter/material.dart';

class DashboardProvider extends ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  int _totalCases = 128;
  int _totalChallans = 245;
  double _totalEarnings = 45680.0;

  int get totalCases => _totalCases;
  int get totalChallans => _totalChallans;
  double get totalEarnings => _totalEarnings;

  // Mock data for lists
  List<Map<String, dynamic>> _recentCases = [
    {
      'id': 'CASE12345',
      'title': 'Illegal Parking at MG Road',
      'status': 'In Progress',
      'date': '12 May 2024',
      'time': '10:30 AM',
    },
    {
      'id': 'CASE12344',
      'title': 'Traffic Signal Jumping',
      'status': 'Open',
      'date': '11 May 2024',
      'time': '04:20 PM',
    },
    {
      'id': 'CASE12343',
      'title': 'No Helmet Violation',
      'status': 'Closed',
      'date': '10 May 2024',
      'time': '01:15 PM',
    },
  ];

  List<Map<String, dynamic>> _recentChallans = [
    {
      'id': 'CHL98765',
      'caseId': 'CASE12345',
      'amount': 500.0,
      'status': 'Paid',
      'date': '15 May 2024',
    },
    {
      'id': 'CHL98764',
      'caseId': 'CASE12344',
      'amount': 1000.0,
      'status': 'Pending',
      'date': '14 May 2024',
    },
  ];

  List<Map<String, dynamic>> get recentCases => _recentCases;
  List<Map<String, dynamic>> get recentChallans => _recentChallans;

  Future<void> fetchDashboardData() async {
    _isLoading = true;
    notifyListeners();

    // Mock API fetch
    await Future.delayed(const Duration(seconds: 1));

    _isLoading = false;
    notifyListeners();
  }
}
