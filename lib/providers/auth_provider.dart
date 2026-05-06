import 'package:flutter/material.dart';
import '../services/local_storage_service.dart';

class AuthProvider extends ChangeNotifier {
  bool _isLoading = false;
  String _aadhaarNumber = '';

  bool get isLoading => _isLoading;
  String get aadhaarNumber => _aadhaarNumber;

  void setAadhaar(String aadhaar) {
    _aadhaarNumber = aadhaar;
    notifyListeners();
  }

  Future<bool> sendOtp() async {
    _isLoading = true;
    notifyListeners();

    // Mock API Call delay
    await Future.delayed(const Duration(seconds: 2));

    _isLoading = false;
    notifyListeners();
    return true; // OTP sent successfully
  }

  Future<bool> verifyOtp(String otp) async {
    _isLoading = true;
    notifyListeners();

    // Mock API Call delay
    await Future.delayed(const Duration(seconds: 2));

    if (otp == '123456') { // Mock valid OTP
      await LocalStorageService.setLoggedIn(true);
      await LocalStorageService.setUserId('PR12345');
      await LocalStorageService.setAadhaar(_aadhaarNumber);
      
      _isLoading = false;
      notifyListeners();
      return true;
    }

    _isLoading = false;
    notifyListeners();
    return false;
  }

  Future<void> logout() async {
    await LocalStorageService.clearAll();
    notifyListeners();
  }
}
