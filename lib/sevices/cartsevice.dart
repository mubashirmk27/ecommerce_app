

// import 'package:dio/dio.dart';
// import 'package:flutter_ecommerce_app/secrets.dart';
// import 'package:flutter_ecommerce_app/sevices/auth_service.dart';
// import 'package:flutter_ecommerce_app/sevices/carthive.dart';
// import 'package:hive/hive.dart';
// import 'package:connectivity_plus/connectivity_plus.dart';

// class CartService {
//   static const String _boxName = 'cartBox';
//   static Box<CartItem>? _cartBox; 

//   static final AuthService _auth = AuthService();

//   // Initialize Hive
//   static Future<void> init() async {
//     try {
   
//       if (!Hive.isBoxOpen(_boxName)) {
//         _cartBox = await Hive.openBox<CartItem>(_boxName);
//       } else {
//         _cartBox = Hive.box<CartItem>(_boxName);
//       }
//       print("CartService initialized successfully - Box is open: ${_cartBox?.isOpen}");
//     } catch (e) {
//       print(" Error initializing CartService: $e");
//       // Re-throw to show error in main.dart
//       rethrow;
//     }
//   }

//   // Safe method to get cart box
//   static Box<CartItem> get _safeCartBox {
//     if (_cartBox == null) {
//       throw Exception('CartService not initialized. Call CartService.init() first.');
//     }
//     return _cartBox!;
//   }

//   // Get all cart items
//   static List<CartItem> getCartItems() {
//     try {
//       return _safeCartBox.values.toList();
//     } catch (e) {
//       print("Error getting cart items: $e");
//       return [];
//     }
//   }

//   // Add item to cart (local + API)
//   static Future<void> addToCart({required CartItem cartItem}) async {
//     try {
//       // check if item already exists
//       final existingKey = _safeCartBox.keys.firstWhere(
//         (key) => _safeCartBox.get(key)?.productId == cartItem.productId,
//         orElse: () => null,
//       );

//       if (existingKey != null) {
//         final existingItem = _safeCartBox.get(existingKey)!;
//         existingItem.quantity += cartItem.quantity;
//         existingItem.amount = existingItem.price * existingItem.quantity;
//         await _safeCartBox.put(existingKey, existingItem);
//       } else {
//         final key = await _safeCartBox.add(cartItem);
//         cartItem.key = key;
//       }

//       // sync with API
//       await _syncCartWithApi();
//     } catch (e) {
//       print("Error adding to cart: $e");
//       rethrow;
//     }
//   }

//   // Sync local cart with API using token refresh
//   static Future<void> _syncCartWithApi() async {
//     try {
//       final cartMap = _safeCartBox.toMap();
//       final unsyncedItems = cartMap.entries
//           .where((entry) => !entry.value.syncedWithApi)
//           .toList();

//       for (final entry in unsyncedItems) {
//         await addToCartApi(entry.value);
//         entry.value.syncedWithApi = true;
//         await _safeCartBox.put(entry.key, entry.value);
//       }
//     } catch (e) {
//       print("Error syncing cart with API: $e");
//     }
//   }

//   // API add-to-cart using AuthService token
//   static Future<void> addToCartApi(CartItem item) async {
//     try {
//       final body = {
//         "product": item.productId,
//         "quantity": item.quantity,
//         "price": item.price.toString(),
//       };

//       final response = await _auth.postWithToken(
//         "$BASE_URL/Product/carts",
//         body,
//       );
//       print(" Status Code: ${response.statusCode}");
//       print(" Data: ${response.data}");

//       if (response.statusCode != 200 && response.statusCode != 201) {
//         print(" API error: ${response.statusCode}");
//       }
//     } catch (e) {
//       print(" Error adding to cart API: $e");
//     }
//   }

//   // Count total quantity of all items
//   static int getCartItemCount() {
//     try {
//       return _safeCartBox.values.fold(0, (sum, item) => sum + item.quantity);
//     } catch (e) {
//       print("Error getting cart item count: $e");
//       return 0;
//     }
//   }

//   // FIXED: Total product count (unique products)
//   static int gettotalCartItemCount() {
//     try {
//       return _safeCartBox.length;
//     } catch (e) {
//       print(" Error in gettotalCartItemCount: $e");
//       // Fallback: Direct Hive access
//       try {
//         if (Hive.isBoxOpen(_boxName)) {
//           final box = Hive.box<CartItem>(_boxName);
//           return box.length;
//         }
//         return 0;
//       } catch (e2) {
//         print(" Fallback also failed: $e2");
//         return 0;
//       }
//     }
//   }

//   // Total price
//   static double getCartTotal() {
//     try {
//       return _safeCartBox.values.fold(0.0, (sum, item) => sum + item.totalPrice);
//     } catch (e) {
//       print("Error getting cart total: $e");
//       return 0.0;
//     }
//   }

//   // Clear all
//   static Future<void> clearCart() async {
//     try {
//       await _safeCartBox.clear();
//     } catch (e) {
//       print("Error clearing cart: $e");
//     }
//   }

//   // Delete item from cart
//   static Future<void> deleteCartItem(int cartId) async {
//     try {
//       // First, try deleting from server
//       final response = await _auth.deleteWithToken("$BASE_URL/Product/carts/$cartId");

//       if (response.statusCode == 200 || response.statusCode == 204) {
//         print("Deleted from server: $cartId");
//       } else if (response.statusCode == 404) {
//         print(" Item not found on server, maybe already deleted");
//       } else {
//         print(" Server returned: ${response.statusCode}");
//       }
//     } catch (e) {
//       print(" Error deleting from server: $e");
//     }

//     // Then, delete locally
//     try {
//       final itemKey = _safeCartBox.keys.firstWhere(
//         (key) => _safeCartBox.get(key)?.cartId == cartId,
//         orElse: () => null,
//       );

//       if (itemKey != null) {
//         await _safeCartBox.delete(itemKey);
//         print("🗑 Deleted from local Hive: $cartId");
//       }
//     } catch (e) {
//       print("Error deleting from Hive: $e");
//     }
//   }

//   // FIXED: getCartFromApi with better error handling
//   static Future<List<CartItem>> getCartFromApi() async {
//     try {
//       // Check connectivity first
//       final connectivity = Connectivity();
//       final connectivityResult = await connectivity.checkConnectivity();
      
//       if (connectivityResult == ConnectivityResult.none) {
//         print("📴 No internet connection - cannot fetch from API");
//         throw Exception('No internet connection');
//       }

//       final response = await _auth.getWithToken(
//         "$BASE_URL/Product/carts",
//       );

//       print(" GET CART Status: ${response.statusCode}");
//       print(" GET CART Response: ${response.data}");

//       if (response.statusCode == 200) {
//         final List<dynamic> data =
//             response.data is List ? response.data : response.data["results"];

//         List<CartItem> cartList = data.map((json) {
//           return CartItem(
//             cartId: json["id"],
//             productId: json["product"]["id"],
//             productName: json["product"]["alias"],
//             price: double.tryParse(json["price"].toString()) ?? 0,
//             quantity: json["quantity"],
//             imageUrl: json["product"]["icon"] ?? "",
//             syncedWithApi: true,
//             addedAt: DateTime.now(),
//           );
//         }).toList();

//         print("Loaded ${cartList.length} items from API");
//         return cartList;
//       }
      
//       print(" API returned status: ${response.statusCode}");
//       return [];
//     } catch (e) {
//       print(" GET CART Error: $e");
//       // Re-throw to handle in UI
//       rethrow;
//     }
//   }

//   static Future<void> syncPendingCartItems() async {
//     try {
//       final box = Hive.box<CartItem>('cartBox');
//       final unsyncedItems = box.values.where((item) => !item.syncedWithApi).toList();

//       for (var item in unsyncedItems) {
//         try {
//           // Try to sync with API
//           await addToCartApi(item);
//           item.syncedWithApi = true;

//           // Update in Hive
//           final key = box.keys.firstWhere(
//             (k) => box.get(k)?.productId == item.productId,
//             orElse: () => null,
//           );
//           if (key != null) await box.put(key, item);
//         } catch (e) {
//           print("Failed to sync cart item ${item.productId}: $e");
//         }
//       }
//     } catch (e) {
//       print("Error syncing pending items: $e");
//     }
//   }
  
//   // New method: Get cart count directly from Hive (for Homepage)
//   static int getCartCountDirect() {
//     try {
//       if (Hive.isBoxOpen(_boxName)) {
//         final box = Hive.box<CartItem>(_boxName);
//         return box.length;
//       }
//       return 0;
//     } catch (e) {
//       return 0;
//     }
//   }
// }

import 'package:dio/dio.dart';
import 'package:flutter_ecommerce_app/secrets.dart';
import 'package:flutter_ecommerce_app/sevices/auth_service.dart';
import 'package:flutter_ecommerce_app/sevices/carthive.dart';
import 'package:hive/hive.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

class CartService {
  static const String _boxName = 'cartBox';
  static Box<CartItem>? _cartBox; 

  static final AuthService _auth = AuthService();

  // Initialize Hive
  static Future<void> init() async {
    try {
      if (!Hive.isBoxOpen(_boxName)) {
        _cartBox = await Hive.openBox<CartItem>(_boxName);
      } else {
        _cartBox = Hive.box<CartItem>(_boxName);
      }
      print("CartService initialized successfully - Box is open: ${_cartBox?.isOpen}");
    } catch (e) {
      print(" Error initializing CartService: $e");
      rethrow;
    }
  }

  // Safe method to get cart box
  static Box<CartItem> get _safeCartBox {
    if (_cartBox == null) {
      throw Exception('CartService not initialized. Call CartService.init() first.');
    }
    return _cartBox!;
  }

  // Get all cart items
  static List<CartItem> getCartItems() {
    try {
      return _safeCartBox.values.toList();
    } catch (e) {
      print("Error getting cart items: $e");
      return [];
    }
  }

  // Add item to cart (local + API)
  static Future<void> addToCart({required CartItem cartItem}) async {
    try {
      // check if item already exists
      final existingKey = _safeCartBox.keys.firstWhere(
        (key) => _safeCartBox.get(key)?.productId == cartItem.productId,
        orElse: () => null,
      );

      if (existingKey != null) {
        final existingItem = _safeCartBox.get(existingKey)!;
        existingItem.quantity += cartItem.quantity;
        existingItem.amount = existingItem.price * existingItem.quantity;
        await _safeCartBox.put(existingKey, existingItem);
      } else {
        final key = await _safeCartBox.add(cartItem);
        cartItem.key = key;
      }

      // sync with API
      await _syncCartWithApi();
    } catch (e) {
      print("Error adding to cart: $e");
      rethrow;
    }
  }

  // Sync local cart with API using token refresh
  static Future<void> _syncCartWithApi() async {
    try {
      final cartMap = _safeCartBox.toMap();
      final unsyncedItems = cartMap.entries
          .where((entry) => !entry.value.syncedWithApi)
          .toList();

      for (final entry in unsyncedItems) {
        await addToCartApi(entry.value);
        entry.value.syncedWithApi = true;
        await _safeCartBox.put(entry.key, entry.value);
      }
    } catch (e) {
      print("Error syncing cart with API: $e");
    }
  }

  // FIXED: API add-to-cart - Now checks if product already exists
  static Future<void> addToCartApi(CartItem item) async {
    try {
      print(" Checking server cart for product ${item.productId}...");
      
      // 1. Get current cart from server
      final getResponse = await _auth.getWithToken("$BASE_URL/Product/carts");
      
      if (getResponse.statusCode == 200) {
        List<dynamic> cartItems = getResponse.data is List 
            ? getResponse.data 
            : getResponse.data["results"] ?? [];
        
        // 2. Check if this product already exists in cart
        for (var cartItem in cartItems) {
          if (cartItem["product"]["id"] == item.productId) {
            // 3. Product exists - UPDATE it
            final cartId = cartItem["id"];
            final currentQuantity = cartItem["quantity"] ?? 0;
            final newQuantity = currentQuantity + item.quantity;
            
            print("Product exists! Updating ID: $cartId");
            print(" Quantity: $currentQuantity + ${item.quantity} = $newQuantity");
            
            final updateResponse = await _auth.putWithToken(
              "$BASE_URL/Product/carts/$cartId",
              {
                "quantity": newQuantity,
                "price": item.price.toString(),
              },
            );
            
            print(" UPDATED cart item");
            print(" Status Code: ${updateResponse.statusCode}");
            
            // Store cartId in local item
            item.cartId = cartId;
            return; // Exit function
          }
        }
      }
      
      // 4. Product doesn't exist - CREATE new
      print(" Product not in cart, creating new...");
      
      final body = {
        "product": item.productId,
        "quantity": item.quantity,
        "price": item.price.toString(),
      };

      final postResponse = await _auth.postWithToken(
        "$BASE_URL/Product/carts",
        body,
      );
      
      print(" CREATED new cart item");
      print(" Status Code: ${postResponse.statusCode}");
      print(" Data: ${postResponse.data}");
      
      // Store the cart ID from response
      if (postResponse.statusCode == 200 || postResponse.statusCode == 201) {
        final responseData = postResponse.data;
        if (responseData is Map && responseData.containsKey("id")) {
          final cartId = responseData["id"];
          item.cartId = cartId;
          print("New cart item ID: $cartId");
        }
      }
      
    } catch (e) {
      print(" Error in addToCartApi: $e");
      rethrow;
    }
  }

  // NEW: Update cart item quantity on API
  static Future<void> updateCartItemApi(int cartId, int quantity, double price) async {
    try {
      final body = {
        "quantity": quantity,
        "price": price.toString(),
      };
      
      final response = await _auth.putWithToken(
        "$BASE_URL/Product/carts/$cartId",
        body,
      );
      
      print(" Updated cart item $cartId to quantity $quantity");
      print(" Status Code: ${response.statusCode}");
      
    } catch (e) {
      print(" Error updating cart item: $e");
      rethrow;
    }
  }

  // Count total quantity of all items
  static int getCartItemCount() {
    try {
      return _safeCartBox.values.fold(0, (sum, item) => sum + item.quantity);
    } catch (e) {
      print("Error getting cart item count: $e");
      return 0;
    }
  }

  // FIXED: Total product count (unique products)
  static int gettotalCartItemCount() {
    try {
      return _safeCartBox.length;
    } catch (e) {
      print(" Error in gettotalCartItemCount: $e");
      try {
        if (Hive.isBoxOpen(_boxName)) {
          final box = Hive.box<CartItem>(_boxName);
          return box.length;
        }
        return 0;
      } catch (e2) {
        print(" Fallback also failed: $e2");
        return 0;
      }
    }
  }

  // Total price
  static double getCartTotal() {
    try {
      return _safeCartBox.values.fold(0.0, (sum, item) => sum + item.totalPrice);
    } catch (e) {
      print("Error getting cart total: $e");
      return 0.0;
    }
  }

  // Clear all
  static Future<void> clearCart() async {
    try {
      await _safeCartBox.clear();
    } catch (e) {
      print("Error clearing cart: $e");
    }
  }

  // Delete item from cart
  static Future<void> deleteCartItem(int cartId) async {
    try {
      // First, try deleting from server
      final response = await _auth.deleteWithToken("$BASE_URL/Product/carts/$cartId");

      if (response.statusCode == 200 || response.statusCode == 204) {
        print("Deleted from server: $cartId");
      } else if (response.statusCode == 404) {
        print(" Item not found on server, maybe already deleted");
      } else {
        print(" Server returned: ${response.statusCode}");
      }
    } catch (e) {
      print(" Error deleting from server: $e");
    }

    // Then, delete locally
    try {
      final itemKey = _safeCartBox.keys.firstWhere(
        (key) => _safeCartBox.get(key)?.cartId == cartId,
        orElse: () => null,
      );

      if (itemKey != null) {
        await _safeCartBox.delete(itemKey);
        print("🗑 Deleted from local Hive: $cartId");
      }
    } catch (e) {
      print("Error deleting from Hive: $e");
    }
  }

  // FIXED: getCartFromApi with better error handling
  static Future<List<CartItem>> getCartFromApi() async {
    try {
      // Check connectivity first
      final connectivity = Connectivity();
      final connectivityResult = await connectivity.checkConnectivity();
      
      if (connectivityResult == ConnectivityResult.none) {
        print("📴 No internet connection - cannot fetch from API");
        throw Exception('No internet connection');
      }

      final response = await _auth.getWithToken(
        "$BASE_URL/Product/carts",
      );

      print(" GET CART Status: ${response.statusCode}");
      print(" GET CART Response: ${response.data}");

      if (response.statusCode == 200) {
        final List<dynamic> data =
            response.data is List ? response.data : response.data["results"];

        List<CartItem> cartList = data.map((json) {
          return CartItem(
            cartId: json["id"],
            productId: json["product"]["id"],
            productName: json["product"]["alias"],
            price: double.tryParse(json["price"].toString()) ?? 0,
            quantity: json["quantity"],
            imageUrl: json["product"]["icon"] ?? "",
            syncedWithApi: true,
            addedAt: DateTime.now(),
          );
        }).toList();

        print("Loaded ${cartList.length} items from API");
        return cartList;
      }
      
      print(" API returned status: ${response.statusCode}");
      return [];
    } catch (e) {
      print(" GET CART Error: $e");
      rethrow;
    }
  }

  static Future<void> syncPendingCartItems() async {
    try {
      final box = Hive.box<CartItem>('cartBox');
      final unsyncedItems = box.values.where((item) => !item.syncedWithApi).toList();

      for (var item in unsyncedItems) {
        try {
          // Try to sync with API
          await addToCartApi(item);
          item.syncedWithApi = true;

          // Update in Hive
          final key = box.keys.firstWhere(
            (k) => box.get(k)?.productId == item.productId,
            orElse: () => null,
          );
          if (key != null) await box.put(key, item);
        } catch (e) {
          print("Failed to sync cart item ${item.productId}: $e");
        }
      }
    } catch (e) {
      print("Error syncing pending items: $e");
    }
  }
  
  // New method: Get cart count directly from Hive (for Homepage)
  static int getCartCountDirect() {
    try {
      if (Hive.isBoxOpen(_boxName)) {
        final box = Hive.box<CartItem>(_boxName);
        return box.length;
      }
      return 0;
    } catch (e) {
      return 0;
    }
  }

  // NEW: Helper to check if product exists in server cart
  static Future<bool> isProductInCart(int productId) async {
    try {
      final cartItems = await getCartFromApi();
      return cartItems.any((item) => item.productId == productId);
    } catch (e) {
      print("Error checking if product in cart: $e");
      return false;
    }
  }
}