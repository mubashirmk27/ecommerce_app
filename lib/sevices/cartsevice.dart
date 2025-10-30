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
  // check if item already exists
  
  final existingKey = _cartBox.keys.firstWhere(
    (key) => _cartBox.get(key)?.productId == cartItem.productId,
    orElse: () => null,
  );

  if (existingKey != null) {
    //  update existing
    final existingItem = _cartBox.get(existingKey)!;
    existingItem.quantity += cartItem.quantity;
    existingItem.amount = existingItem.price * existingItem.quantity;
    await _cartBox.put(existingKey, existingItem);
  } else {
    // add new
    final int key = await _cartBox.add(cartItem);
    cartItem.key = key;
  }

  // sync with API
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
 static Future<void> _addToCartApi(String token, CartItem item, int userId) async {
  try {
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
      print('⚠️ API error: ${response.statusCode}');
    }

  } on DioException catch (e) {
    if (e.type == DioExceptionType.connectionError) {
      print('⚠️ Bad response from server: ${e.response?.statusCode}');
    } else if (e.type == DioExceptionType.connectionTimeout) {
      print('⏳ Connection timed out while adding to cart.');
    } else if (e.type == DioExceptionType.receiveTimeout) {
      print('⏳ Server took too long to respond while adding to cart.');
    } else if (e.type == DioExceptionType.badResponse) {
      print('⚠️ Bad response from server: ${e.response?.statusCode}');
    } else {
      print('❌ Dio error: ${e.message}');
    }
  } catch (e) {
    print('❌ Unknown error while adding to cart: $e');
  }
}

  // Get  cart count
  static int getCartItemCount() {
    return _cartBox.values.fold(0, (sum, item) => sum + item.quantity);
  }
 // Get  total cart count
   static int gettotalCartItemCount() {
    return _cartBox.values.fold(0, (sum, CartItem) => CartItem.productId);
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
    if (e.type == DioExceptionType.connectionError) {
      print('🚫 Cannot connect to server while deleting cart item.');
    } else if (e.type == DioExceptionType.connectionTimeout) {
      print('⏳ Connection timed out while deleting cart item.');
    } else if (e.type == DioExceptionType.receiveTimeout) {
      print('⏳ Server took too long to respond while deleting cart item.');
    } else if (e.type == DioExceptionType.badResponse) {
      if (e.response?.statusCode == 404) {
        print('Item not found on server, skipped.');
      } else {
        print('⚠️ Bad response from server: ${e.response?.statusCode}');
      }
    } else {
      print('❌ Dio error while deleting cart item: ${e.message}');
    }
  } catch (e) {
    print('❌ Unknown error while deleting cart item: $e');
  }
}

}
