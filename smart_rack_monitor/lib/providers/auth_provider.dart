import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';

class AuthProvider with ChangeNotifier {
  User? _user;
  String? _token;
  bool _isLoading = false;

  User? get user => _user;
  String? get token => _token;
  bool get isLoading => _isLoading;

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    try {
      final result = await AuthService.login(email, password);

      if (result != null) {
        _user = result['user'];
        _token = result['token'];
        _isLoading = false;
        notifyListeners();
        return true;
      }
    } catch (e) {
      print('Login provider error: $e');
    }

    _isLoading = false;
    notifyListeners();
    return false;
  }

  Future<bool> register(
    String firstName,
    String email,
    String password,
    String role,
  ) async {
    _isLoading = true;
    notifyListeners();

    try {
      final result = await AuthService.register(
        firstName,
        email,
        password,
        role,
      );

      if (result != null) {
        _user = result['user'];
        _token = result['token'];
        _isLoading = false;
        notifyListeners();
        return true;
      }
    } catch (e) {
      print('Register provider error: $e');
    }

    _isLoading = false;
    notifyListeners();
    return false;
  }

  Future<void> logout() async {
    if (_token != null) {
      await AuthService.logout(_token!);
    }
    _user = null;
    _token = null;
    notifyListeners();
  }

  void setUser(User user, String token) {
    _user = user;
    _token = token;
    notifyListeners();
  }
}
