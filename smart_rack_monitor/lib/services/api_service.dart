import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;
  final dynamic error;

  ApiException({
    required this.message,
    this.statusCode,
    this.error,
  });

  @override
  String toString() {
    return 'ApiException: $message${statusCode != null ? ' (Status: $statusCode)' : ''}';
  }
}

class ApiService {
  static const String baseUrl = 'http://10.0.2.2:5000/api'; // émulateur Android
  static const int timeoutSeconds = 30;

  static Map<String, String> _getHeaders(String? token) {
    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  static dynamic _handleResponse(http.Response response) {
    if (kDebugMode) {
      print('API Response: ${response.statusCode} - ${response.body}');
    }
    try {
      final responseBody = json.decode(utf8.decode(response.bodyBytes));
      if (response.statusCode >= 200 && response.statusCode < 300) {
        return responseBody;
      } else {
        throw ApiException(
          message: responseBody['message'] ?? 'Une erreur est survenue',
          statusCode: response.statusCode,
          error: responseBody['error'],
        );
      }
    } catch (e) {
      throw ApiException(
        message: 'Erreur de traitement de la réponse',
        statusCode: response.statusCode,
      );
    }
  }

  static Future<dynamic> get(String endpoint, {String? token}) async {
    try {
      final response = await http
          .get(Uri.parse('$baseUrl/$endpoint'), headers: _getHeaders(token))
          .timeout(const Duration(seconds: timeoutSeconds));
      return _handleResponse(response);
    } on SocketException {
      throw ApiException(message: 'Problème de connexion internet');
    } on http.ClientException {
      throw ApiException(message: 'Erreur de connexion au serveur');
    } catch (e) {
      throw ApiException(message: 'Erreur inattendue: $e');
    }
  }

  static Future<dynamic> post(String endpoint, dynamic data,
      {String? token}) async {
    try {
      final response = await http
          .post(Uri.parse('$baseUrl/$endpoint'),
              headers: _getHeaders(token), body: json.encode(data))
          .timeout(const Duration(seconds: timeoutSeconds));
      return _handleResponse(response);
    } on SocketException {
      throw ApiException(message: 'Problème de connexion internet');
    } on http.ClientException {
      throw ApiException(message: 'Erreur de connexion au serveur');
    } catch (e) {
      throw ApiException(message: 'Erreur inattendue: $e');
    }
  }

  static Future<dynamic> put(String endpoint, dynamic data,
      {String? token}) async {
    try {
      final response = await http
          .put(Uri.parse('$baseUrl/$endpoint'),
              headers: _getHeaders(token), body: json.encode(data))
          .timeout(const Duration(seconds: timeoutSeconds));
      return _handleResponse(response);
    } on SocketException {
      throw ApiException(message: 'Problème de connexion internet');
    } on http.ClientException {
      throw ApiException(message: 'Erreur de connexion au serveur');
    } catch (e) {
      throw ApiException(message: 'Erreur inattendue: $e');
    }
  }

  static Future<dynamic> patch(String endpoint, dynamic data,
      {String? token}) async {
    try {
      final response = await http
          .patch(Uri.parse('$baseUrl/$endpoint'),
              headers: _getHeaders(token), body: json.encode(data))
          .timeout(const Duration(seconds: timeoutSeconds));
      return _handleResponse(response);
    } on SocketException {
      throw ApiException(message: 'Problème de connexion internet');
    } on http.ClientException {
      throw ApiException(message: 'Erreur de connexion au serveur');
    } catch (e) {
      throw ApiException(message: 'Erreur inattendue: $e');
    }
  }

  static Future<dynamic> delete(String endpoint, {String? token}) async {
    try {
      final response = await http
          .delete(Uri.parse('$baseUrl/$endpoint'), headers: _getHeaders(token))
          .timeout(const Duration(seconds: timeoutSeconds));
      return _handleResponse(response);
    } on SocketException {
      throw ApiException(message: 'Problème de connexion internet');
    } on http.ClientException {
      throw ApiException(message: 'Erreur de connexion au serveur');
    } catch (e) {
      throw ApiException(message: 'Erreur inattendue: $e');
    }
  }
}
