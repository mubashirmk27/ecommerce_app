import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/secrets.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  // ✅ Use EXACT endpoint path as per your server
  static const String _baseIp = BASE_URL;
  static const String _loginUrl = '$_baseIp/Auth/login'; // ✅ Capital 'A' as per your server

  final Dio _dio = Dio();
  
  // ✅ Login with exact endpoint
  Future<bool> login(String username, String password, BuildContext context) async {
    try {
      print('🔐 Attempting login to: $_loginUrl');
      print('👤 Username: $username');

      final response = await _dio.post(
        _loginUrl,
        data: {
          'username': 'mubashirmk',
          'password': 'mubashir123'
        },
        options: Options(
          headers: {'Content-Type': 'application/json'},
        ),
      );

      print('✅ Login Response Status: ${response.statusCode}');
      print('📦 Response Data: ${response.data}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        String? token;
        
        // Handle different response formats
        if (response.data['access'] != null) {
          token = response.data['access'];
          print('✅ Found token in "access" field');
        } else if (response.data['token'] != null) {
          if (response.data['token'] is String) {
            token = response.data['token'];
            print('✅ Found token in "token" field (string)');
          } else if (response.data['token'] is Map) {
            token = response.data['token']['access'];
            print('✅ Found token in "token.access" field');
          }
        } else if (response.data['auth_token'] != null) {
          token = response.data['auth_token'];
          print('✅ Found token in "auth_token" field');
        } else if (response.data['jwt'] != null) {
          token = response.data['jwt'];
          print('✅ Found token in "jwt" field');
        }
        
        if (token != null && token.isNotEmpty) {
          await _saveToken(token);
          _showSnackbar(context, 'Login successful!', Colors.green);
          
          // Print token details for debugging
          print('🎉 Login successful!');
          print('🔑 Token: ${token.substring(0, 30)}...');
          print('📏 Token length: ${token.length}');
          
          return true;
        } else {
          print('❌ No valid token found in response');
          _showSnackbar(context, 'Login failed: No token received', Colors.red);
          return false;
        }
      } else {
        _showSnackbar(context, 'Login failed: Server returned ${response.statusCode}', Colors.red);
        return false;
      }
    } on DioException catch (e) {
      print('❌ Login DioError: ${e.message}');
      print('❌ Error Type: ${e.type}');
      
      String errorMessage = 'Login failed';
      
      if (e.response != null) {
        print('❌ Server Response: ${e.response?.data}');
        print('❌ Status Code: ${e.response?.statusCode}');
        
        if (e.response?.statusCode == 401) {
          errorMessage = 'Invalid username or password';
        } else if (e.response?.statusCode == 400) {
          errorMessage = 'Bad request - check your input';
        } else if (e.response?.statusCode == 404) {
          errorMessage = 'Login endpoint not found';
          print('⚠️ Check if endpoint $_loginUrl exists');
        } else if (e.response?.statusCode == 500) {
          errorMessage = 'Server error - please try again later';
        }
      }
      
      _showSnackbar(context, errorMessage, Colors.red);
      return false;
    } catch (e) {
      print('❌ Unexpected error: $e');
      _showSnackbar(context, 'Unexpected error occurred', Colors.red);
      return false;
    }
  }

  void _showSnackbar(BuildContext context, String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        duration: Duration(seconds: 3),
      ),
    );
  }

  Future<bool> isLoggedIn() async {
    final token = await getToken();
    final isValid = token != null && token.isNotEmpty;
    print('🔐 User logged in: $isValid');
    return isValid;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('access_token');
    print('✅ User logged out - token removed');
  }

  Future<int?> getUserId() async {
    final token = await getToken();
    if (token == null) {
      print('❌ No token available for user ID extraction');
      return null;
    }
    
    try {
      final parts = token.split('.');
      if (parts.length != 3) {
        print('❌ Invalid JWT format - expected 3 parts');
        return null;
      }
      
      // Fix base64 padding
      String payload = parts[1];
      switch (payload.length % 4) {
        case 1: payload += '==='; break;
        case 2: payload += '=='; break;
        case 3: payload += '='; break;
      }
      
      final decoded = utf8.decode(base64Url.decode(payload));
      final payloadMap = json.decode(decoded);
      
      print('🔍 JWT Payload: $payloadMap');
      
      // Try different user ID fields
      final possibleFields = ['user_id', 'sub', 'id', 'userId', 'user', 'uid'];
      for (var field in possibleFields) {
        if (payloadMap[field] != null) {
          final userId = int.tryParse(payloadMap[field].toString());
          if (userId != null) {
            print('✅ Found user ID: $userId in field: $field');
            return userId;
          }
        }
      }
      
      print('❌ No user ID found in token payload');
      print('📋 Available fields: ${payloadMap.keys}');
      return null;
    } catch (e) {
      print('❌ Error parsing token: $e');
      return null;
    }
  }

  Future<void> _saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('access_token', token);
    print('💾 Token saved successfully');
    
    // Verify token was saved
    final savedToken = await getToken();
    if (savedToken == token) {
      print('✅ Token verification: SUCCESS');
    } else {
      print('❌ Token verification: FAILED');
    }
  }
  

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');
    
    if (token != null) {
      print('🔑 Retrieved token from storage: ${token.substring(0, 30)}...');
    } else {
      print('❌ No token found in storage');
    }
    
    return token;
  }

  // ✅ Test connection to login endpoint
  Future<bool> testConnection() async {
    try {
      final response = await _dio.get(
        '${BASE_URL}/Auth/login',
        options: Options(
          validateStatus: (status) => status! < 500,
        ),
      );
      
      print('🔗 Connection test: ${response.statusCode}');
      return true;
    } catch (e) {
      print('❌ Connection test failed: $e');
      return false;
    }
  }
  
}