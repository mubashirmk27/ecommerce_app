import 'package:dio/dio.dart';
import 'package:flutter_ecommerce_app/secrets.dart';
import 'package:flutter_ecommerce_app/sevices/carthive.dart';
import 'package:hive/hive.dart';

class CartService {
  static const String _boxName = 'cartBox';
  static late Box<CartItem> _cartBox;

  // Dio instance
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: BASE_URL,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {'Content-Type': 'application/json'},
    ),
  );

  // Initialize Hive
  static Future<void> init() async {
    await Hive.openBox<CartItem>(_boxName);
    _cartBox = Hive.box<CartItem>(_boxName);
  }

  // Get all cart items from local storage
  static List<CartItem> getCartItems() {
    return _cartBox.values.toList();
  }

  // Add item to cart (local + API)
  static Future<void> addToCart({
    required String token,
    required CartItem cartItem,
    required int userId,
  }) async {
    final int key = await _cartBox.add(cartItem);
    cartItem.key = key;

    await _syncCartWithApi(token, userId);
  }

  // Sync local cart with API
  static Future<void> _syncCartWithApi(String token, int userId) async {
    final cartMap = _cartBox.toMap();
    final unsyncedItems =
        cartMap.entries.where((entry) => !entry.value.syncedWithApi).toList();

    for (final entry in unsyncedItems) {
      await _addToCartApi(token, entry.value, userId);
      entry.value.syncedWithApi = true;
      await _cartBox.put(entry.key, entry.value);
    }
  }

  // API call to add to cart
  static Future<void> _addToCartApi(
      String token, CartItem item, int userId) async {
    final body = {
      "product": item.productId,
      "user": userId,
      "quantity": item.quantity,
      "price": item.price.toString(),
      "amount": (item.price * item.quantity).toStringAsFixed(2),
    };

    final response = await _dio.post(
      '/Product/carts',
      data: body,
      options: Options(headers: {'Authorization': 'Bearer $token'}),
    );

    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception('API error: ${response.statusCode}');
    }
  }

  // Get total cart count
  static int getCartItemCount() {
    return _cartBox.values.fold(0, (sum, item) => sum + item.quantity);
  }

  // Get total cart amount
  static double getCartTotal() {
    return _cartBox.values.fold(0.0, (sum, item) => sum + item.totalPrice);
  }

  // Clear entire cart
  static Future<void> clearCart({String? token, int? cartItemId}) async {
    await _cartBox.clear();
    if (token != null && cartItemId != null) {
      await deleteCartItem(token, cartItemId);
    }
  }

  // Delete single cart item by ID
  static Future<void> deleteCartItem(String token, int cartItemId) async {
  final itemKey = _cartBox.keys.firstWhere(
    (key) => _cartBox.get(key)?.productId == cartItemId,
    orElse: () => null,
  );
  if (itemKey != null) await _cartBox.delete(itemKey);

  try {
    await _dio.delete(
      '/Product/carts/$cartItemId',
      options: Options(headers: {'Authorization': 'Bearer $token'}),
    );
  } on DioException catch (e) {
    if (e.response?.statusCode == 404) {
      print('Item not found on server, skipped');
    } else {
      rethrow;
    }
  }
}

}
