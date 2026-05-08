
// import 'dart:convert';
// import 'package:dio/dio.dart';
// import 'package:flutter_ecommerce_app/about/checkout_model.dart';
// import 'package:flutter_ecommerce_app/about/models/product_model.dart';
// import 'package:flutter_ecommerce_app/secrets.dart';
// import 'package:flutter_ecommerce_app/sevices/auth_service.dart';
// import 'package:flutter_ecommerce_app/sevices/carthive.dart';

// class OrderService {
//   final Dio _dio = Dio();

//   final AuthService _auth = AuthService(); 
//   OrderService() {
//     _dio.options = BaseOptions(
//       baseUrl: BASE_URL,
//       connectTimeout: Duration(seconds: 30),
//       receiveTimeout: Duration(seconds: 30),
//     );
    
//     _dio.interceptors.add(LogInterceptor(
//       requestBody: true,
//       responseBody: true,
//     ));
//   }

//   ///  Create Sales Order with Cart Items
//   Future<Map<String, dynamic>> createSalesOrder({
 
//     required List<CartItem> cartItems,
//     required double subtotal,
//     required double tax,
//     required double total,
//     required String status,
//     NewAddress? selectedAddress, 
    
//   }) async {
//     try {
     
//       // Debug cart items
//       cartItems.forEach((item) {
//         print('   - ${item.productName} (ID: ${item.productId}) x ${item.quantity} = ₹${item.price * item.quantity}');
//       });

//       // Prepare order data for API
//   final orderData = {
//   'amount': total,

//   'description': 'Order from Flutter app',
//   'discount': 0,
//   'details': cartItems.map((item) => {
//         'product': item.productId,
//         // 'batch': item.isBatch,            // <-- FIXED
//       //  'unit': item.baseUom!.id, // <-- FIXED
//         'quantity': item.quantity,
//         'price': item.price,
//         'total': item.price * item.quantity,
//       }).toList(),
//   'subtotal': subtotal,
//   'tax_amount': tax,
//   'total_amount': total,
//     'status':status ,
//   'order_date': DateTime.now().toIso8601String(),
//   if (selectedAddress != null) 'new_address': selectedAddress.toJson(),
    
  
// };


//       print('📦 API Request Data:');
//       print(json.encode(orderData));

//       // Make API call
//       final response = await _auth.postWithToken(
//          '$BASE_URL/Product/ecommerce/orders',
//        orderData,
       
//       );

//       return _handleOrderResponse(response);
//     } on DioException catch (e) {
//       return _handleDioError(e);
//     } catch (e) {
//       return {
//         'success': false,
//         'message': 'Unexpected error: $e',
//         'error': 'UNKNOWN_ERROR',
//       };
//     }
//   }

//   ///  Handle API Response
//   Map<String, dynamic> _handleOrderResponse(Response response) {
//     print('📡 API Response: ${response.statusCode}');
//     print('   - Data: ${response.data}');

//     if (response.statusCode == 201 || response.statusCode == 200) {
//       return {
//         'success': true,
//         'message': 'Order placed successfully!',
//         'data': response.data,
//         'orderId': response.data['id'] ?? response.data['order_id'],
//         'orderNumber': response.data['order_number'] ?? 'N/A',
//         'status': response.data['status'] ?? 'confirmed',
//       };
//     } else {
//       return {
//         'success': false,
//         'message': 'Failed to create order: ${response.statusCode}',
//         'statusCode': response.statusCode,
//       };
//     }
//   }

//   ///  Handle Dio Errors
//  Map<String, dynamic> _handleDioError(DioException e) {
//   print(' DIO ERROR FULL DETAILS:');
//   print('------------------------------------');
//   print('REQUEST → ${e.requestOptions.method} ${e.requestOptions.uri}');
//   print('HEADERS → ${e.requestOptions.headers}');
//   print('DATA SENT → ${e.requestOptions.data}');
//   print('------------------------------------');
//   print('RESPONSE STATUS → ${e.response?.statusCode}');
//   print('RESPONSE DATA → ${jsonEncode(e.response?.data)}');
//   print('------------------------------------');
//   print('DIO ERROR TYPE → ${e.type}');
//   print('DIO ERROR MESSAGE → ${e.message}');
//   print('------------------------------------');

//   // rest same as before
//   String message = 'Network error occurred';
//   String errorType = 'NETWORK_ERROR';

//   if (e.response != null) {
//     switch (e.response!.statusCode) {
//       case 400:
//         message = 'Invalid order data. Please check your items.';
//         errorType = 'BAD_REQUEST';
//         break;
//       case 401:
//         message = 'Authentication failed. Please login again.';
//         errorType = 'UNAUTHORIZED';
//         break;
//       case 500:
//         message = 'Server error. Please try again later.';
//         errorType = 'SERVER_ERROR';
//         break;
//       default:
//         message = 'API Error (${e.response!.statusCode})';
//     }
//   }

//   return {
//     'success': false,
//     'message': message,
//     'error': errorType,
//     'dioError': e.message,
//   };
// }

//   ///  Get Order History
//   Future<List<CheckoutRequest>> getOrderHistory() async {
//     try {
//       final response = await _auth.getWithToken(
//         '/Product/ecommerce/orders',
       
//       );

//       if (response.statusCode == 200) {
//         final List<dynamic> data = response.data;
//         return data.map((json) => CheckoutRequest.fromJson(json)).toList();
//       } else {
//         throw Exception('Failed to fetch orders: ${response.statusCode}');
//       }
//     } on DioException catch (e) {
//       throw Exception('Network error: ${e.message}');
//     }
//   }

  
  
//   Future<CheckoutRequest> getOrderDetails( int orderId) async {
//     try {
//       final response = await _auth.getWithToken(
//         '/Product/ecommerce/orders/$orderId',
       
//       );

//       if (response.statusCode == 200) {
//         return CheckoutRequest.fromJson(response.data);
//       } else {
//         throw Exception('Failed to fetch order details: ${response.statusCode}');
//       }
//     } on DioException catch (e) {
//       throw Exception('Network error: ${e.message}');
//     }
//   }
// }
import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter_ecommerce_app/about/checkout_model.dart';
import 'package:flutter_ecommerce_app/about/models/product_model.dart';
import 'package:flutter_ecommerce_app/secrets.dart';
import 'package:flutter_ecommerce_app/sevices/auth_service.dart';

class OrderService {
  final Dio _dio = Dio();
  final AuthService _auth = AuthService();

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

  /// Create Sales Order from Cart objects (not CartItem)
  Future<Map<String, dynamic>> createSalesOrderFromCart({
    required List<Cart> cartItems,
    required double total,
    required NewAddress? selectedAddress,
  }) async {
    try {
      print(' Creating order from ${cartItems.length} cart items');

      // Prepare order data from Cart objects
      final orderData = {
        'amount': total.toString(),
        'description': 'Order from Flutter app',
        'discount': 0,
        'details': cartItems.map((cart) => {
          'product': cart.product?.id ?? cart.id,
          'quantity': cart.quantity,
          'price': cart.price.toString(),
          'total': cart.amount.toString(),
        }).toList(),
        'subtotal': total,
        'tax_amount': 0,
        'total_amount': total,
        'status': 'Pending',
        'order_date': DateTime.now().toIso8601String(),
        if (selectedAddress != null) 'new_address': selectedAddress.toJson(),
      };

      print('📦 API Request Data:');
      print(json.encode(orderData));

      // Make API call
      final response = await _auth.postWithToken(
        '$BASE_URL/Product/ecommerce/orders',
        orderData,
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

  /// Handle Order Response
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

  /// Handle Dio Errors
  Map<String, dynamic> _handleDioError(DioException e) {
    print(' DIO ERROR FULL DETAILS:');
    print('REQUEST → ${e.requestOptions.method} ${e.requestOptions.uri}');
    print('HEADERS → ${e.requestOptions.headers}');
    print('DATA SENT → ${e.requestOptions.data}');
    print('RESPONSE STATUS → ${e.response?.statusCode}');
    print('RESPONSE DATA → ${jsonEncode(e.response?.data)}');
    print('DIO ERROR TYPE → ${e.type}');
    print('DIO ERROR MESSAGE → ${e.message}');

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

  /// Get Order History
  Future<List<CheckoutRequest>> getOrderHistory() async {
    try {
      final response = await _auth.getWithToken(
        '/Product/ecommerce/orders',
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => CheckoutRequest.fromJson(json)).toList();
      } else {
        throw Exception('Failed to fetch orders: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Network error: ${e.message}');
    }
  }

  /// Get Order Details
  Future<CheckoutRequest> getOrderDetails(int orderId) async {
    try {
      final response = await _auth.getWithToken(
        '/Product/ecommerce/orders/$orderId',
      );

      if (response.statusCode == 200) {
        return CheckoutRequest.fromJson(response.data);
      } else {
        throw Exception('Failed to fetch order details: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Network error: ${e.message}');
    }
  }
}