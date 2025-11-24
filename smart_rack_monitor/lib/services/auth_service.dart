import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user_model.dart';
import 'api_service.dart';

class AuthService {
  static Future<Map<String, dynamic>?> login(
    String email,
    String password,
  ) async {
    try {
      final response = await ApiService.post('auth/login', {
        'email': email,
        'password': password,
      });

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return {'user': User.fromJson(data['user']), 'token': data['token']};
      }
      return null;
    } catch (e) {
      print('Login error: $e');
      return null;
    }
  }

  static Future<Map<String, dynamic>?> register(
    String firstName,
    String email,
    String password,
    String role,
  ) async {
    try {
      final response = await ApiService.post('auth/register', {
        'firstName': firstName,
        'email': email,
        'password': password,
        'role': role,
      });

      if (response.statusCode == 201) {
        final data = json.decode(response.body);
        return {'user': User.fromJson(data['user']), 'token': data['token']};
      }
      return null;
    } catch (e) {
      print('Register error: $e');
      return null;
    }
  }

  static Future<bool> logout(String token) async {
    try {
      final response = await ApiService.post('auth/logout', {}, token: token);
      return response.statusCode == 200;
    } catch (e) {
      print('Logout error: $e');
      return false;
    }
  }
}
