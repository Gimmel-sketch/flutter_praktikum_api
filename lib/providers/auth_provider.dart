import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();
  bool _isLoading = false;
  String? _errorMessage;
  Map<String, dynamic>? _fieldErrors;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  Map<String, dynamic>? get fieldErrors => _fieldErrors;

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    final result = await _authService.login(email: email, password: password);

    _isLoading = false;
    _errorMessage = result['success'] ? null : result['message'];
    _fieldErrors = result['errors'];
    notifyListeners();

    return result['success'];
  }

  Future<bool> register(
      String name, String email, String password, String confirmPassword) async {
    _isLoading = true;
    notifyListeners();

    final result = await _authService.register(
      name: name,
      email: email,
      password: password,
      passwordConfirmation: confirmPassword,
    );

    _isLoading = false;
    _errorMessage = result['success'] ? null : result['message'];
    _fieldErrors = result['errors'];
    notifyListeners();

    return result['success'];
  }

  Future<void> logout() async {
    await _authService.logout();
    notifyListeners();
  }

  void clearErrors() {
    _errorMessage = null;
    _fieldErrors = null;
    notifyListeners();
  }
}