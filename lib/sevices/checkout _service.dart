

import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter_ecommerce_app/about/checkout_model.dart';
import 'package:flutter_ecommerce_app/about/models/product_model.dart';
import 'package:flutter_ecommerce_app/secrets.dart';
import 'package:flutter_ecommerce_app/sevices/auth_service.dart';
import 'package:flutter_ecommerce_app/sevices/carthive.dart';

class OrderService {
  final Dio _dio = Dio();

  final AuthService _authService = AuthService(); 
  OrderService() {
    _dio.options = BaseOptions(
      baseUrl: BASE_URL,
      connectTimeout: Duration(seconds: 30),
      receiveTimeout: Duration(seconds: 30),
    );
    
    _dio.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
    ));
  }

  /// ✅ Create Sales Order with Cart Items
  Future<Map<String, dynamic>> createSalesOrder({
    required String token,
    required List<CartItem> cartItems,
    required double subtotal,
    required double tax,
    required double total,
  }) async {
    try {
      print('🛒 ORDER CREATION STARTED');
      print('   - Cart Items: ${cartItems.length}');
      print('   - Token: ${token != null ? "Exists" : "NULL"}');

      // Validation
      if (token.isEmpty) throw Exception('Token required');
      if (cartItems.isEmpty) throw Exception('Cart empty');

      // Debug cart items
      cartItems.forEach((item) {
        print('   - ${item.productName} (ID: ${item.productId}) x ${item.quantity} = ₹${item.price * item.quantity}');
      });

      // Prepare order data for API
   final orderData = {
  'customer': await _authService.getUserId(),
  'amount': total,
  'delivery_address': 1,
  'description': 'Order from Flutter app',
  'discount': 0,
  'details': cartItems.map((item) => {
    'product': item.productId, 
     'batch': 1,
    'unit':1,

    'quantity':item.quantity,// ✅ must match backend field name
    'price': item.price,    // ✅ required by backend
    'total': item.price * item.quantity ,// ✅ required by backend
    
    


  }).toList(),
  'subtotal': subtotal,
  'tax_amount': tax,
  'total_amount': total,
  'order_date': DateTime.now().toIso8601String(),
  'status': 'pending',
};




      print('📦 API Request Data:');
      print(json.encode(orderData));

      // Make API call
      final response = await _dio.post(
        '/Transaction/sales-orders',
        data: orderData,
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
        ),
      );

      return _handleOrderResponse(response);
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      return {
        'success': false,
        'message': 'Unexpected error: $e',
        'error': 'UNKNOWN_ERROR',
      };
    }
  }

  /// ✅ Handle API Response
  Map<String, dynamic> _handleOrderResponse(Response response) {
    print('📡 API Response: ${response.statusCode}');
    print('   - Data: ${response.data}');

    if (response.statusCode == 201 || response.statusCode == 200) {
      return {
        'success': true,
        'message': 'Order placed successfully!',
        'data': response.data,
        'orderId': response.data['id'] ?? response.data['order_id'],
        'orderNumber': response.data['order_number'] ?? 'N/A',
        'status': response.data['status'] ?? 'confirmed',
      };
    } else {
      return {
        'success': false,
        'message': 'Failed to create order: ${response.statusCode}',
        'statusCode': response.statusCode,
      };
    }
  }

  /// ✅ Handle Dio Errors
 Map<String, dynamic> _handleDioError(DioException e) {
  print('❌ DIO ERROR FULL DETAILS:');
  print('------------------------------------');
  print('REQUEST → ${e.requestOptions.method} ${e.requestOptions.uri}');
  print('HEADERS → ${e.requestOptions.headers}');
  print('DATA SENT → ${e.requestOptions.data}');
  print('------------------------------------');
  print('RESPONSE STATUS → ${e.response?.statusCode}');
  print('RESPONSE DATA → ${jsonEncode(e.response?.data)}');
  print('------------------------------------');
  print('DIO ERROR TYPE → ${e.type}');
  print('DIO ERROR MESSAGE → ${e.message}');
  print('------------------------------------');

  // rest same as before
  String message = 'Network error occurred';
  String errorType = 'NETWORK_ERROR';

  if (e.response != null) {
    switch (e.response!.statusCode) {
      case 400:
        message = 'Invalid order data. Please check your items.';
        errorType = 'BAD_REQUEST';
        break;
      case 401:
        message = 'Authentication failed. Please login again.';
        errorType = 'UNAUTHORIZED';
        break;
      case 500:
        message = 'Server error. Please try again later.';
        errorType = 'SERVER_ERROR';
        break;
      default:
        message = 'API Error (${e.response!.statusCode})';
    }
  }

  return {
    'success': false,
    'message': message,
    'error': errorType,
    'dioError': e.message,
  };
}

  /// ✅ Get Order History
  Future<List<SalesOrderResponse>> getOrderHistory(String token) async {
    try {
      final response = await _dio.get(
        '/Transaction/sales-orders',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
        ),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => SalesOrderResponse.fromJson(json)).toList();
      } else {
        throw Exception('Failed to fetch orders: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Network error: ${e.message}');
    }
  }

  /// ✅ Get Single Order Details
  Future<SalesOrderResponse> getOrderDetails(String token, int orderId) async {
    try {
      final response = await _dio.get(
        '/Transaction/sales-orders/$orderId',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
        ),
      );

      if (response.statusCode == 200) {
        return SalesOrderResponse.fromJson(response.data);
      } else {
        throw Exception('Failed to fetch order details: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Network error: ${e.message}');
    }
  }
}