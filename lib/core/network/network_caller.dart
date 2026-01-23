import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:logger/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/services.dart';
import 'network_response.dart';

class NetworkCaller {
  static final Logger _logger = Logger();
  static const String _tokenKey = 'auth_token';
  static const String _uNameKey = 'auth_name';
  static const String _uEmailKey = 'auth_email';
  static const String _uIdKey = 'auth_id';

  static Future<NetworkResponse> postRequest({
    required String url,
    Map<String, dynamic>? body,
  }) async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final String? token = prefs.getString(_tokenKey);

      final headers = {
        'Content-Type': 'application/json',
        if (token != null) 'Authorization': 'Bearer $token',
      };

      _logger.i('Request: $url\nHeaders: $headers\nBody: $body');

      final response = await http.post(
        Uri.parse(url),
        headers: headers,
        body: jsonEncode(body),
      );

      _logger.i('Response: ${response.statusCode}\nBody: ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        return NetworkResponse(
          statusCode: response.statusCode,
          isSuccess: true,
          body: jsonDecode(response.body),
        );
      } else {
        return NetworkResponse(
          statusCode: response.statusCode,
          isSuccess: false,
          body: jsonDecode(response.body), // Sometimes errors have a body too
        );
      }
    } on MissingPluginException {
      _logger.e(
        'Error: MissingPluginException. Please full restart the app to link native plugins.',
      );
      return NetworkResponse(
        statusCode: -1,
        isSuccess: false,
        errorMessage:
            'Native plugin missing. Please restart the app completely.',
      );
    } catch (e) {
      _logger.e('Error: $e');
      return NetworkResponse(
        statusCode: -1,
        isSuccess: false,
        errorMessage: e.toString(),
      );
    }
  }

  static Future<NetworkResponse> getRequest({required String url}) async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final String? token = prefs.getString(_tokenKey);

      final headers = {
        'Content-Type': 'application/json',
        if (token != null) 'Authorization': 'Bearer $token',
      };

      _logger.i('Request: $url\nHeaders: $headers');

      final response = await http.get(Uri.parse(url), headers: headers);

      _logger.i('Response: ${response.statusCode}\nBody: ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        return NetworkResponse(
          statusCode: response.statusCode,
          isSuccess: true,
          body: jsonDecode(response.body),
        );
      } else {
        return NetworkResponse(
          statusCode: response.statusCode,
          isSuccess: false,
          body: jsonDecode(response.body),
        );
      }
    } on MissingPluginException {
      _logger.e(
        'Error: MissingPluginException. Please full restart the app to link native plugins.',
      );
      return NetworkResponse(
        statusCode: -1,
        isSuccess: false,
        errorMessage:
            'Native plugin missing. Please restart the app completely.',
      );
    } catch (e) {
      _logger.e('Error: $e');
      return NetworkResponse(
        statusCode: -1,
        isSuccess: false,
        errorMessage: e.toString(),
      );
    }
  }

  // Helper to save token (used later in Login)
  static Future<void> saveToken(String token) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, token);
  }

  static Future<void> saveUserData(String name, String email, String id) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(_uNameKey, name);
    await prefs.setString(_uEmailKey, email);
    await prefs.setString(_uIdKey, id);
  }

  static Future<Map<String, String>> getUserData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return {
      'name': prefs.getString(_uNameKey) ?? 'User',
      'email': prefs.getString(_uEmailKey) ?? '',
      'id': prefs.getString(_uIdKey) ?? '',
    };
  }

  static Future<bool> isUserLoggedIn() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? token = prefs.getString(_tokenKey);
    return token != null && token.isNotEmpty;
  }
}
