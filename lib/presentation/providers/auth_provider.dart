import 'package:flutter/material.dart';
import '../../data/models/models.dart';

enum AuthStatus { initial, loading, authenticated, unauthenticated, error }

class AuthProvider extends ChangeNotifier {
  AuthStatus _status = AuthStatus.initial;
  UserModel? _user;
  String? _errorMessage;
  String? _pendingPhone;
  String? _pendingEmail;
  String? _pendingName;

  AuthStatus get status => _status;
  UserModel? get user => _user;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _status == AuthStatus.authenticated;

  void setPendingRegistration({
    required String name,
    required String email,
    required String phone,
  }) {
    _pendingName = name;
    _pendingEmail = email;
    _pendingPhone = phone;
    notifyListeners();
  }

  Future<bool> login(String emailOrPhone, String password) async {
    _status = AuthStatus.loading;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 2));

    // Mock successful login
    _user = UserModel(
      id: 'user_001',
      name: 'Rahman',
      email: emailOrPhone.contains('@') ? emailOrPhone : 'rahman@example.com',
      phone: '+8801712345678',
      role: UserRole.host,
      isVerified: true,
    );
    _status = AuthStatus.authenticated;
    notifyListeners();
    return true;
  }

  Future<bool> signUp(
    String name,
    String email,
    String phone,
    String password,
  ) async {
    _status = AuthStatus.loading;
    _pendingName = name;
    _pendingEmail = email;
    _pendingPhone = phone;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));
    _status = AuthStatus.unauthenticated;
    notifyListeners();
    return true; // Navigate to OTP
  }

  Future<bool> verifyOtp(String otp) async {
    _status = AuthStatus.loading;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 2));

    // Mock OTP verification
    _user = UserModel(
      id: 'user_002',
      name: _pendingName ?? 'User',
      email: _pendingEmail ?? '',
      phone: _pendingPhone ?? '',
      role: UserRole.parker,
      isVerified: true,
    );
    _status = AuthStatus.authenticated;
    notifyListeners();
    return true;
  }

  Future<void> setUserRole(UserRole role) async {
    if (_user != null) {
      _user = _user!.copyWith(role: role);
      notifyListeners();
    }
  }

  void logout() {
    _user = null;
    _status = AuthStatus.unauthenticated;
    notifyListeners();
  }
}
