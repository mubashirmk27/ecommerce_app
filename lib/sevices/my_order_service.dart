import 'package:dio/dio.dart';
import 'package:flutter_ecommerce_app/about/models/my_order.dart';
import 'package:flutter_ecommerce_app/secrets.dart';
import 'package:flutter_ecommerce_app/sevices/auth_service.dart';

class MyOrderService {
       final AuthService _auth = AuthService();
  final Dio _dio = Dio();
  final String baseUrl = "$BASE_URL";

  /// Fetch single order by ID
  Future<MyOrder> fetchOrderById(int orderId, String token) async {
    try {
      final response = await _dio.get(
        "$baseUrl/CustomerArea/my-order-detailed/$orderId",
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          },
        ),
      );

      if (response.statusCode == 200) {
        return MyOrder.fromJson(response.data);
      } else {
        throw Exception("Failed to load order: ${response.statusMessage}");
      }
    } catch (e) {
      throw Exception("Error fetching order: $e");
    }
  }

  /// Fetch all orders
  Future<List<MyOrder>> fetchAllOrders() async {
    try {
      final response = await _auth.getWithToken( 
        "$BASE_URL/CustomerArea/my-order-detailed",
        
      );

      if (response.statusCode == 200) {
        List data = response.data;
        return data.map((json) => MyOrder.fromJson(json)).toList();
      } else {
        throw Exception("Failed to load orders: ${response.statusMessage}");
      }
    } catch (e) {
      throw Exception("Error fetching orders: $e");
    }
  }

  /// Create a new order (if needed)
  Future<MyOrder> createOrder(MyOrder order, String token) async {
    try {
      final response = await _dio.post(
        "$baseUrl/CustomerArea/my-order-detailed",
        data: order.toJson(),
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          },
        ),
      );

      if (response.statusCode == 201) {
        return MyOrder.fromJson(response.data);
      } else {
        throw Exception("Failed to create order: ${response.statusMessage}");
      }
    } catch (e) {
      throw Exception("Error creating order: $e");
    }
  }

}
