import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/secrets.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const String _baseIp = BASE_URL;
  static const String _sendOtpUrl = '$_baseIp/Auth/send-otp';
  static const String _verifyOtpUrl = '$_baseIp/Auth/verify-otp';
 static const String _refreshUrl = '$_baseIp/Api/token/refresh/';
 


  final Dio _dio = Dio();
  Future<bool> isLoggedIn() async {
  final token = await getToken();
  return token != null && token.isNotEmpty;
}


  // Send OTP
  Future<bool> sendOtp(String phoneNumber, BuildContext context) async {
    try {
      final response = await _dio.post(
        _sendOtpUrl,
        data: {"phone_number": phoneNumber},
        options: Options(headers: {'Content-Type': 'application/json'}),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        _showSnackbar(context, 'OTP sent successfully!', Colors.green);
        return true;
      } else {
        _showSnackbar(context, 'Failed to send OTP', Colors.red);
        return false;
      }
    } catch (e) {
      _showSnackbar(context, 'Error sending OTP', Colors.red);
      return false;
    }
  }

  // 2 Verify OTP
  Future<bool> verifyOtp(String phoneNumber, String otp, BuildContext context) async {
    try {
      final response = await _dio.post(
        _verifyOtpUrl,
        data: {
          "phone_number": phoneNumber,
          "otp": otp,
        },
        options: Options(headers: {'Content-Type': 'application/json'}),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        String token = response.data['token']['access'];
         String refresh = response.data['token']['refresh'];
        debugPrint("Saved refresh token: $refresh");


        await _saveToken(token, refresh);
        _showSnackbar(context, 'Login successful!', Colors.green);
        return true;
      } else {
        _showSnackbar(context, 'Invalid OTP', Colors.red);
        return false;
      }
    } catch (e) {
      _showSnackbar(context, 'Error verifying OTP', Colors.red);
      return false;
    }
  }

  void _showSnackbar(BuildContext context, String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: color, duration: const Duration(seconds: 3)),
    );
  }




  Future<void> _saveToken(String token,String refresh) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('access_token', token);
     await prefs.setString('refresh_token', refresh);
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('access_token');
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('access_token');
  }

  // Optional: extract user id from JWT
  Future<int?> getUserId() async {
    final token = await getToken();
    if (token == null) return null;

    try {
      final parts = token.split('.');
      if (parts.length != 3) return null;

      String payload = parts[1];
      switch (payload.length % 4) {
        case 1: payload += '==='; break;
        case 2: payload += '=='; break;
        case 3: payload += '='; break;
      }

      final decoded = utf8.decode(base64Url.decode(payload));
      final payloadMap = json.decode(decoded);

      final possibleFields = ['user_id', 'sub', 'id', 'userId', 'user', 'uid'];
      for (var field in possibleFields) {
        if (payloadMap[field] != null) {
          return int.tryParse(payloadMap[field].toString());
        }
      }
      return null;
    } catch (e) {
      return null;
    }
  
}
//refresh token
Future<bool> refreshAccessToken() async {
  final prefs = await SharedPreferences.getInstance();
  final refreshToken = prefs.getString('refresh_token');

  debugPrint("🔍 Using refresh token: $refreshToken");

  if (refreshToken == null) {
    debugPrint(" No refresh token found");
    return false;
  }

  try {
    debugPrint("📡 Sending refresh request → $_refreshUrl");
    debugPrint("📨 Body: { refresh: $refreshToken }");

    final response = await _dio.post(
      _refreshUrl,
      data: {"refresh": refreshToken},   //  CORRECT
      options: Options(headers: {'Content-Type': 'application/json'}),
    );
   print("REFRESH URL => $_refreshUrl");

    debugPrint("🔁 Refresh Response Status: ${response.statusCode}");
    debugPrint("🔁 Refresh Response Body: ${response.data}");

    if (response.statusCode == 200) {
      String newAccessToken = response.data['access'];
      await prefs.setString('access_token', newAccessToken);
      debugPrint(' Access token refreshed successfully');
      return true;
    } else {
      debugPrint(' Refresh token expired or invalid');
      return false;
    }
  } catch (e) {
    debugPrint(' Error refreshing token: $e');
    return false;
  }
}


//get refresh token 
Future<Response> getWithToken(String url) async {
  final prefs = await SharedPreferences.getInstance();
  String? token = prefs.getString('access_token');

    debugPrint("🔎 GET Request → $url");
    debugPrint("🔐 Using Access Token: $token");
  try {
    final response = await _dio.get(
      url,
      options: Options(headers: {'Authorization': 'Bearer $token'}),
    );
    return response;
  } on DioException catch (e) {
    if (e.response?.statusCode == 401) {
      bool refreshed = await refreshAccessToken();
      if (refreshed) {
        String? newToken = prefs.getString('access_token');
        final retryResponse = await _dio.get(
          url,
          options: Options(headers: {'Authorization': 'Bearer $newToken'}),
        );
        return retryResponse;
      }
    }
    rethrow;
  }
}
// POST with Token (supports refresh token)
Future<Response> postWithToken(String url, dynamic data) async {
  final prefs = await SharedPreferences.getInstance();
  String? token = prefs.getString('access_token');

  debugPrint("📨 POST → $url");
  debugPrint("🔐 Access Token: $token");

  try {
    final response = await _dio.post(
      url,
      data: data,
      options: Options(headers: {'Authorization': 'Bearer $token'}),
    );
    return response;
  } on DioException catch (e) {
    if (e.response?.statusCode == 401) {
      bool refreshed = await refreshAccessToken();
      if (refreshed) {
        String? newToken = prefs.getString('access_token');

        final retryResponse = await _dio.post(
          url,
          data: data,
          options: Options(headers: {'Authorization': 'Bearer $newToken'}),
        );
        return retryResponse;
      }
    }
    rethrow;
  }
}


// DELETE with token
Future<Response> deleteWithToken(String url) async {
  final prefs = await SharedPreferences.getInstance();
  String? token = prefs.getString('access_token');

  debugPrint("🗑 DELETE → $url");
  debugPrint("🔐 Using token: $token");

  try {
    final response = await _dio.delete(
      url,
      options: Options(headers: {'Authorization': 'Bearer $token'}),
    );
    return response;
  } on DioException catch (e) {
    if (e.response?.statusCode == 401) {
      bool refreshed = await refreshAccessToken();
      if (refreshed) {
        String? newToken = prefs.getString('access_token');

        final retryResponse = await _dio.delete(
          url,
          options: Options(headers: {'Authorization': 'Bearer $newToken'}),
        );

        return retryResponse;
      }
    }
    rethrow;
  }
}

Future<Response> putWithToken(String url, dynamic data) async {
  final prefs = await SharedPreferences.getInstance();
  String? token = prefs.getString('access_token');

  debugPrint("✏️ PUT → $url");
  debugPrint("🔐 Access Token: $token");

  try {
    final response = await _dio.put(
      url,
      data: data,
      options: Options(headers: {'Authorization': 'Bearer $token'}),
    );
    return response;
  } on DioException catch (e) {
    if (e.response?.statusCode == 401) {
      bool refreshed = await refreshAccessToken();
      if (refreshed) {
        String? newToken = prefs.getString('access_token');

        final retryResponse = await _dio.put(
          url,
          data: data,
          options: Options(headers: {'Authorization': 'Bearer $newToken'}),
        );
        return retryResponse;
      }
    }
    rethrow;
  }
}


}
