// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_ecommerce_app/about/models/product_model.dart';
// import 'package:flutter_ecommerce_app/screen/checkout_screen.dart';
// import 'package:flutter_ecommerce_app/secrets.dart';
// import 'package:flutter_ecommerce_app/sevices/carthive.dart';
// import 'package:flutter_ecommerce_app/sevices/cartsevice.dart';
// import 'package:flutter_ecommerce_app/token.dart';
// import 'package:hive/hive.dart';

// class CartScreen extends StatefulWidget {
//   const CartScreen({super.key});

//   @override
//   State<CartScreen> createState() => _CartScreenState();
// }

// class _CartScreenState extends State<CartScreen> {
//   List<Cart> _cartItems = [];

//   @override
//   void initState() {
//     super.initState();
//     _loadCartItems();
//   }

//  void _loadCartItems() async {
//   // 1. Fetch items from API
//   final apiItems = await CartService.getCartFromApi();
//   final box = Hive.box<CartItem>('cartBox');

//   // 2. Clear old local cart (optional but recommended)
//   await box.clear();

//   // 3. Convert API items into Hive model and save
//   for (var item in apiItems) {
//     final cartItem = CartItem(
//       productId: item.productId,
//       productName: item.productName,
//       price: item.price,
//       imageUrl: item.imageUrl,
//       quantity: item.quantity,
//       addedAt: DateTime.now(),
//       syncedWithApi: true,
//       cartId: item.cartId,
//       // amount: item.price * item.quantity,
//     );

//     await box.add(cartItem);
//   }

//   // 4. Convert API items to screen model
//   final mapped = apiItems.map((item) => Cart(
//         id: item.cartId!,
//         quantity: item.quantity,
//         price: item.price,
//         amount: item.price * item.quantity,
//         product: NestedProduct(
//           id: item.productId,
//           alias: item.productName,
//           icon: item.imageUrl,
//         ),
//       )).toList();

//   // 5. Finally update UI
//   setState(() => _cartItems = mapped);
// }


//   void _removeItem(int cartId) async {
//   final box = Hive.box<CartItem>('cartBox');

//   try {
//     // Step 1: Delete from API first
//     await CartService.deleteCartItem(cartId);

//     // Step 2: Delete locally from Hive
//     final key = box.keys.firstWhere(
//       (k) => box.get(k)?.cartId == cartId,
//       orElse: () => null,
//     );

//     if (key != null) {
//       await box.delete(key);
//     }

//     // Step 3: Update UI
//     setState(() {
//       _cartItems.removeWhere((item) => item.id == cartId);
//     });

//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text('Item removed successfully')),
//     );

//   } catch (e) {
//     print(" Error removing item: $e");
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text('Failed to remove item')),
//     );
//   }
// }


//   void _updateQuantity(int cartId, int newQuantity) async {
//     if (newQuantity < 1) return;

//     final box = Hive.box<CartItem>('cartBox');
//     final key = box.keys.firstWhere(
//       (k) => box.get(k)?.productId == cartId,
//       orElse: () => null,
//     );

//     if (key != null) {
//       final cartItem = box.get(key)!;
//       cartItem.quantity = newQuantity;
//       cartItem.amount = cartItem.price * newQuantity;
//       await box.put(key, cartItem);

//       setState(() {
//         final index = _cartItems.indexWhere((item) => item.id == cartId);
//         if (index != -1) {
//           _cartItems[index].quantity = newQuantity;
//           _cartItems[index].amount = cartItem.amount;
//         }
//       });
//     }
//   }

//   double _calculateTotal() {
//     return _cartItems.fold(0, (sum, item) => sum + item.amount);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         title: const Text('My Cart'),
//         centerTitle: true,
//         actions: [
//           IconButton(
//             icon: Icon(Icons.refresh),
//             onPressed: _loadCartItems,
//           )
//         ],
//       ),
//       body: _cartItems.isEmpty
//           ? Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Icon(Icons.shopping_cart_outlined, size: 64, color: Colors.grey),
//                   SizedBox(height: 16),
//                   Text('Your cart is empty',
//                       style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//                   SizedBox(height: 8),
//                   Text('Add some items to get started',
//                       style: TextStyle(color: Colors.grey)),
//                 ],
//               ),
//             )
//           : Column(
//               children: [
//                 Expanded(
//                   child: ListView.builder(
//                     itemCount: _cartItems.length,
//                     itemBuilder: (context, index) {
//                       final item = _cartItems[index];
//                       return _buildCartItem(item);
//                     },
//                   ),
//                 ),
//                 _buildCheckoutSection(),
//               ],
//             ),
//     );
//   }

//    Widget _buildCartItem(Cart item) {
//     return Card(
//       margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//       color: Colors.white,
//       child: Padding(
//         padding: const EdgeInsets.all(12.0),
//         child: Row(
//           children: [
//             _buildProductImage(item),
//             SizedBox(width: 12),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(item.product?.alias ?? 'No Name',
//                       style: TextStyle(fontSize: 16, ),
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis),
//                   SizedBox(height: 4),
//                   Text('₹${item.amount.toStringAsFixed(2)}',
//                       style: TextStyle(
//                           fontSize: 14, color: Colors.green, fontWeight: FontWeight.bold)),
//                 ],
//               ),
//             ),
//             _buildQuantityControls(item),
//           ],
//         ),
//       ),
//     );
//   }
// Widget _buildProductImage(Cart item) {

//   String iconPath = item.product!.icon.startsWith("/")
//       ? item.product!.icon
//       : "/${item.product!.icon}";

//   String imageUrl = "$image_URL$iconPath";
//   return Container(
//     width: 80,
//     height: 80,
//     decoration: BoxDecoration(
//       borderRadius: BorderRadius.circular(8),
//       color: Colors.grey[200],
//     ),
//     child: item.product != null && item.product!.icon.isNotEmpty
//         ? ClipRRect(
//             borderRadius: BorderRadius.circular(8),
//             child: Image.network(
//              imageUrl,
             
//               fit: BoxFit.cover,
//               loadingBuilder: (context, child, loadingProgress) {
//                 if (loadingProgress == null) return child;
//                 return Center(
//                   child: CircularProgressIndicator(strokeWidth: 2),
//                 );
                
//               },
              
//               errorBuilder: (context, error, stackTrace) {

//                 return Center(
//                   child: Icon(Icons.broken_image, size: 32),
//                 );
                
//               },
//             ),
//           )
//         : Center(
//             child: Icon(Icons.image_not_supported, size: 32),
//           ),
//   );
// }


//   Widget _buildQuantityControls(Cart item) {
//     return Column(
//       children: [
//         Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             IconButton(
//               icon: Icon(Icons.remove, size: 20),
//               onPressed: () => _updateQuantity(item.id, item.quantity - 1),
//               padding: EdgeInsets.zero,
//               constraints: BoxConstraints(),
//             ),
//             Container(
//               padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
//               decoration:
//                   BoxDecoration(border: Border.all(color: Colors.grey), borderRadius: BorderRadius.circular(4)),
//               child: Text('${item.quantity}', style: TextStyle(fontWeight: FontWeight.w400)),
//             ),
//             IconButton(
//               icon: Icon(Icons.add, size: 20),
//               onPressed: () => _updateQuantity(item.id, item.quantity + 1),
//               padding: EdgeInsets.zero,
//               constraints: BoxConstraints(),
//             ),
//           ],
//         ),
//         SizedBox(height: 4),
//         Text('₹${item.amount.toStringAsFixed(2)}',
//             style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue[800],fontSize: 14)),
//         TextButton(
//           onPressed: () => _removeItem(item.id),
//           child: Text('Remove', style: TextStyle(color: Colors.red)),
//         ),
//       ],
//     );
//   }
// Widget _buildCheckoutSection() {
//   final totalAmount = _calculateTotal();

//   return Container(
//     padding: EdgeInsets.all(16),
//     decoration: BoxDecoration(
//       color: Colors.white,
//       borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
//       boxShadow: [
//         BoxShadow(
//           color: Colors.black12,
//           blurRadius: 15,
//           offset: Offset(0, -3),
//         ),
//       ],
//     ),
//     child: Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [

//         Row(
//           children: [
//             Text(
//               "Price Details",
//               style: TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ],
//         ),
//         SizedBox(height: 12),

//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text("Total Items",
//                 style: TextStyle(fontSize: 14, color: Colors.grey[700])),
//             Text("${_cartItems.length}",
//                 style: TextStyle(
//                     fontSize: 15,
//                     fontWeight: FontWeight.w600,
//                     color: Colors.black)),
//           ],
//         ),

//         SizedBox(height: 8),

//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text(
//               "Total Amount",
//               style: TextStyle(
//                 fontSize: 15,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//             Text(
//               "₹${totalAmount.toStringAsFixed(2)}",
//               style: TextStyle(
//                 fontSize: 20,
//                 color: Colors.green,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ],
//         ),

//         SizedBox(height: 12),

//         Container(
//           padding: EdgeInsets.symmetric(vertical: 6),
//           decoration: BoxDecoration(
//             color: Colors.green.shade50,
//             borderRadius: BorderRadius.circular(6),
//           ),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Icon(Icons.check_circle, color: Colors.green, size: 18),
//               SizedBox(width: 6),
//               Text(
//                 "You will save more on this order",
//                 style: TextStyle(
//                   fontSize: 13,
//                   fontWeight: FontWeight.w500,
//                   color: Colors.green.shade700,
//                 ),
//               ),
//             ],
//           ),
//         ),

//         SizedBox(height: 14),

//         SizedBox(
//           width: double.infinity,
//           height: 50,
//           child: ElevatedButton(
//             onPressed: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (_) => CheckoutScreen(
//                     cartItems: _cartItems,
//                     totalAmount: totalAmount,
//                   ),
//                 ),
//               );
//             },
//             style: ElevatedButton.styleFrom(
//               backgroundColor:  Color(0xFF2B2F73), // Flipkart Blue
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(8),
//               ),
//             ),
//             child: Text(
//               "Checkout",
//               style: TextStyle(
//                 fontSize: 17,
//                 fontWeight: FontWeight.w600,
//                 color: Colors.white,
//               ),
//             ),
//           ),
//         ),
//       ],
//     ),
//   );
// }


// }

// import 'dart:convert';
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:connectivity_plus/connectivity_plus.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_ecommerce_app/about/models/product_model.dart';
// import 'package:flutter_ecommerce_app/screen/checkout_screen.dart';
// import 'package:flutter_ecommerce_app/secrets.dart';
// import 'package:flutter_ecommerce_app/sevices/auth_service.dart';
// import 'package:flutter_ecommerce_app/sevices/carthive.dart';
// import 'package:flutter_ecommerce_app/sevices/cartsevice.dart';
// import 'package:flutter_ecommerce_app/sevices/connectivityservice.dart'; // Your connectivity service
// import 'package:hive/hive.dart';
// import 'package:http/http.dart' as http;

// class CartScreen extends StatefulWidget {
//   const CartScreen({super.key});

//   @override
//   State<CartScreen> createState() => _CartScreenState();
// }

// class _CartScreenState extends State<CartScreen> {
//   List<Cart> _cartItems = [];
//   bool _isLoading = true;
//   bool _isOnline = true;
//   final ConnectivityService _connectivityService = ConnectivityService();

//   @override
//   void initState() {
//     super.initState();
//     _loadCartItems();
//     _listenToConnectivity();
//   }

//   void _listenToConnectivity() {
//     _connectivityService.connectivityStream.listen((results) {
//       bool newStatus = results.any((result) => result != ConnectivityResult.none);
//       if (newStatus != _isOnline) {
//         setState(() {
//           _isOnline = newStatus;
//         });
//         // If came back online, sync cart
//         if (newStatus) {
//           _syncPendingChanges();
//         }
//       }
//     });
//   }

//   Future<void> _syncPendingChanges() async {
//     final box = Hive.box<CartItem>('cartBox');
//     final unsyncedItems = box.values.where((item) => !item.syncedWithApi).toList();
    
//     for (var item in unsyncedItems) {
//       try {
//         await CartService.addToCartApi(item);
//         item.syncedWithApi = true;
        
//         final key = box.keys.firstWhere(
//           (k) => box.get(k)?.productId == item.productId,
//           orElse: () => null,
//         );
//         if (key != null) await box.put(key, item);
//       } catch (e) {
//         print("Failed to sync item ${item.productId}: $e");
//       }
//     }
//   }

//   Future<void> _loadCartItems() async {
//     setState(() => _isLoading = true);
    
//     try {
//       // Use the isConnected() method instead of isOnline getter
//       _isOnline = await _connectivityService.isConnected();
      
//       if (_isOnline) {
//         // Online: Load from API
//         await _loadFromAPI();
//       } else {
//         // Offline: Load from local Hive
//         await _loadFromLocalHive();
//       }
//     } catch (e) {
//       print("Error loading cart items: $e");
//       // Fallback to local storage
//       await _loadFromLocalHive();
//       _isOnline = false;
//     } finally {
//       setState(() => _isLoading = false);
//     }
//   }

//   Future<void> _loadFromAPI() async {
//     try {
//       final apiItems = await CartService.getCartFromApi();
      
//       final mapped = apiItems.map((apiItem) {
//         return Cart(
//           id: apiItem.cartId ?? 0,
//           quantity: apiItem.quantity,
//           price: apiItem.price,
//           amount: apiItem.price * apiItem.quantity,
//           product: NestedProduct(
//             id: apiItem.productId,
//             alias: apiItem.productName,
//             icon: apiItem.imageUrl,
//           ),
//         );
//       }).toList();

//       setState(() => _cartItems = mapped);
      
//       await _syncLocalHiveWithApi(apiItems);
//     } catch (e) {
//       print("Error loading from API: $e");
//       throw e;
//     }
//   }

//   Future<void> _loadFromLocalHive() async {
//     final box = Hive.box<CartItem>('cartBox');
//     final localItems = box.values.toList();
    
//     final mapped = localItems.map((item) {
//       return Cart(
//         id: item.cartId ?? 0,
//         quantity: item.quantity,
//         price: item.price,
//         amount: item.price * item.quantity,
//         product: NestedProduct(
//           id: item.productId,
//           alias: item.productName,
//           icon: item.imageUrl,
//         ),
//       );
//     }).toList();
    
//     setState(() => _cartItems = mapped);
//   }

//   Future<void> _syncLocalHiveWithApi(List<CartItem> apiItems) async {
//     final box = Hive.box<CartItem>('cartBox');
    
//     await box.clear();
    
//     for (var item in apiItems) {
//       final cartItem = CartItem(
//         productId: item.productId,
//         productName: item.productName,
//         price: item.price,
//         imageUrl: item.imageUrl,
//         quantity: item.quantity,
//         addedAt: DateTime.now(),
//         syncedWithApi: true,
//         cartId: item.cartId,
//       );
//       await box.add(cartItem);
//     }
//   }

//   Future<void> _updateQuantity(int cartId, int newQuantity) async {
//     if (newQuantity < 1) return;
    
//     try {
//       if (_isOnline) {
//         final response = await http.put(
//           Uri.parse('$BASE_URL/Product/carts/$cartId/'),
//           headers: {
//             'Authorization': 'Bearer ${await AuthService().getToken()}',
//             'Content-Type': 'application/json',
//           },
//           body: jsonEncode({'quantity': newQuantity}),
//         );

//         if (response.statusCode != 200) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text('Failed to update quantity on server')),
//           );
//           return;
//         }
//       }
      
//       final box = Hive.box<CartItem>('cartBox');
      
//       final key = box.keys.firstWhere(
//         (k) {
//           final item = box.get(k);
//           return item?.cartId == cartId;
//         },
//         orElse: () => null,
//       );

//       if (key != null) {
//         final cartItem = box.get(key)!;
//         cartItem.quantity = newQuantity;
//         cartItem.amount = cartItem.price * newQuantity;
        
//         if (!_isOnline) {
//           cartItem.syncedWithApi = false;
//         }
        
//         await box.put(key, cartItem);
//       }

//       setState(() {
//         final index = _cartItems.indexWhere((item) => item.id == cartId);
//         if (index != -1) {
//           _cartItems[index].quantity = newQuantity;
//           _cartItems[index].amount = _cartItems[index].price * newQuantity;
//         }
//       });
      
//     } catch (e) {
//       print("Error updating quantity: $e");
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Error: ${e.toString()}')),
//       );
//     }
//   }

//   Future<void> _removeItem(int cartId) async {
//     try {
//       if (_isOnline) {
//         await CartService.deleteCartItem(cartId);
//       }
      
//       final box = Hive.box<CartItem>('cartBox');
      
//       final key = box.keys.firstWhere(
//         (k) {
//           final item = box.get(k);
//           return item?.cartId == cartId;
//         },
//         orElse: () => null,
//       );

//       if (key != null) {
//         await box.delete(key);
//       }

//       setState(() {
//         _cartItems.removeWhere((item) => item.id == cartId);
//       });

//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Item removed successfully')),
//       );
      
//     } catch (e) {
//       print("Error removing item: $e");
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Failed to remove item: ${e.toString()}')),
//       );
//     }
//   }

//   double _calculateTotal() {
//     return _cartItems.fold(0.0, (sum, item) => sum + item.amount);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         title: const Text('My Cart'),
//         centerTitle: true,
//         actions: [
//           // Online/Offline indicator
//           Icon(
//             _isOnline ? Icons.wifi : Icons.wifi_off,
//             color: _isOnline ? Colors.green : Colors.red,
//           ),
//           IconButton(
//             icon: Icon(Icons.refresh),
//             onPressed: _loadCartItems,
//           ),
//         ],
//       ),
//       body: _isLoading
//           ? Center(child: CircularProgressIndicator())
//           : _cartItems.isEmpty
//               ? Center(
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Icon(Icons.shopping_cart_outlined, size: 64, color: Colors.grey),
//                       SizedBox(height: 16),
//                       Text('Your cart is empty',
//                           style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//                       SizedBox(height: 8),
//                       Text('Add some items to get started',
//                           style: TextStyle(color: Colors.grey)),
//                       if (!_isOnline)
//                         Padding(
//                           padding: const EdgeInsets.only(top: 16),
//                           child: Text('(Offline Mode)',
//                               style: TextStyle(color: Colors.orange)),
//                         ),
//                     ],
//                   ),
//                 )
//               : Column(
//                   children: [
//                     if (!_isOnline)
//                       Container(
//                         padding: EdgeInsets.all(8),
//                         color: Colors.orange.shade100,
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Icon(Icons.wifi_off, size: 16, color: Colors.orange),
//                             SizedBox(width: 8),
//                             Text('Offline Mode ',
//                                 style: TextStyle(color: Colors.orange.shade800)),
//                           ],
//                         ),
//                       ),
//                     Expanded(
//                       child: ListView.builder(
//                         itemCount: _cartItems.length,
//                         itemBuilder: (context, index) {
//                           final item = _cartItems[index];
//                           return _buildCartItem(item);
//                         },
//                       ),
//                     ),
//                     _buildCheckoutSection(),
//                   ],
//                 ),
//     );
//   }

//   Widget _buildCartItem(Cart item) {
//     return Card(
//       margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//       color: Colors.white,
//       child: Padding(
//         padding: const EdgeInsets.all(12.0),
//         child: Row(
//           children: [
//             _buildProductImage(item),
//             SizedBox(width: 12),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(item.product?.alias ?? 'No Name',
//                       style: TextStyle(fontSize: 16, ),
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis),
//                   SizedBox(height: 4),
//                   Text('₹${item.amount.toStringAsFixed(2)}',
//                       style: TextStyle(
//                           fontSize: 14, color: Colors.green, fontWeight: FontWeight.bold)),
//                 ],
//               ),
//             ),
//             _buildQuantityControls(item),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildProductImage(Cart item) {
//     String iconPath = item.product!.icon.startsWith("/")
//         ? item.product!.icon
//         : "/${item.product!.icon}";

//     String imageUrl = "$image_URL$iconPath";
//     return Container(
//       width: 80,
//       height: 80,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(8),
//         color: Colors.grey[200],
//       ),
//       child: item.product != null && item.product!.icon.isNotEmpty
//           ? ClipRRect(
//               borderRadius: BorderRadius.circular(8),
//               child: Image.network(
//                 imageUrl,
//                 fit: BoxFit.cover,
//                 loadingBuilder: (context, child, loadingProgress) {
//                   if (loadingProgress == null) return child;
//                   return Center(
//                     child: CircularProgressIndicator(strokeWidth: 2),
//                   );
//                 },
//                 errorBuilder: (context, error, stackTrace) {
//                   return Center(
//                     child: Icon(Icons.broken_image, size: 32),
//                   );
//                 },
//               ),
//             )
//           : Center(
//               child: Icon(Icons.image_not_supported, size: 32),
//             ),
//     );
//   }

//   Widget _buildQuantityControls(Cart item) {
//     return Column(
//       children: [
//         Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             IconButton(
//               icon: Icon(Icons.remove, size: 20),
//               onPressed: () => _updateQuantity(item.id, item.quantity - 1),
//               padding: EdgeInsets.zero,
//               constraints: BoxConstraints(),
//             ),
//             Container(
//               padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
//               decoration:
//                   BoxDecoration(border: Border.all(color: Colors.grey), borderRadius: BorderRadius.circular(4)),
//               child: Text('${item.quantity}', style: TextStyle(fontWeight: FontWeight.w400)),
//             ),
//             IconButton(
//               icon: Icon(Icons.add, size: 20),
//               onPressed: () => _updateQuantity(item.id, item.quantity + 1),
//               padding: EdgeInsets.zero,
//               constraints: BoxConstraints(),
//             ),
//           ],
//         ),
//         SizedBox(height: 4),
//         Text('₹${item.amount.toStringAsFixed(2)}',
//             style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue[800], fontSize: 14)),
//         TextButton(
//           onPressed: () => _removeItem(item.id),
//           child: Text('Remove', style: TextStyle(color: Colors.red)),
//         ),
//       ],
//     );
//   }

//   Widget _buildCheckoutSection() {
//     final totalAmount = _calculateTotal();

//     return Container(
//       padding: EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black12,
//             blurRadius: 15,
//             offset: Offset(0, -3),
//           ),
//         ],
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Row(
//             children: [
//               Text(
//                 "Price Details",
//                 style: TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ],
//           ),
//           SizedBox(height: 12),

//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text("Total Items",
//                   style: TextStyle(fontSize: 14, color: Colors.grey[700])),
//               Text("${_cartItems.length}",
//                   style: TextStyle(
//                       fontSize: 15,
//                       fontWeight: FontWeight.w600,
//                       color: Colors.black)),
//             ],
//           ),

//           SizedBox(height: 8),

//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 "Total Amount",
//                 style: TextStyle(
//                   fontSize: 15,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//               Text(
//                 "₹${totalAmount.toStringAsFixed(2)}",
//                 style: TextStyle(
//                   fontSize: 20,
//                   color: Colors.green,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ],
//           ),

//           SizedBox(height: 12),

//           Container(
//             padding: EdgeInsets.symmetric(vertical: 6),
//             decoration: BoxDecoration(
//               color: Colors.green.shade50,
//               borderRadius: BorderRadius.circular(6),
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Icon(Icons.check_circle, color: Colors.green, size: 18),
//                 SizedBox(width: 6),
//                 Text(
//                   "You will save more on this order",
//                   style: TextStyle(
//                     fontSize: 13,
//                     fontWeight: FontWeight.w500,
//                     color: Colors.green.shade700,
//                   ),
//                 ),
//               ],
//             ),
//           ),

//           SizedBox(height: 14),

//           SizedBox(
//             width: double.infinity,
//             height: 50,
//             child: ElevatedButton(
//               onPressed: _isOnline ? () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (_) => CheckoutScreen(
//                       cartItems: _cartItems,
//                       totalAmount: totalAmount,
//                     ),
//                   ),
//                 );
//               } : null,
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: _isOnline ? Color(0xFF2B2F73) : Colors.grey,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//               ),
//               child: Text(
//                 _isOnline ? "Checkout" : "Checkout (Offline)",
//                 style: TextStyle(
//                   fontSize: 17,
//                   fontWeight: FontWeight.w600,
//                   color: Colors.white,
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'dart:async'; // Add this import
import 'dart:convert';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/about/models/product_model.dart';
import 'package:flutter_ecommerce_app/screen/checkout_screen.dart';
import 'package:flutter_ecommerce_app/secrets.dart';
import 'package:flutter_ecommerce_app/sevices/auth_service.dart';
import 'package:flutter_ecommerce_app/sevices/carthive.dart';
import 'package:flutter_ecommerce_app/sevices/cartsevice.dart';
import 'package:flutter_ecommerce_app/sevices/connectivityservice.dart';
import 'package:hive/hive.dart';
import 'package:http/http.dart' as http;

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  List<Cart> _cartItems = [];
  bool _isLoading = true;
  bool _isOnline = true;
  final ConnectivityService _connectivityService = ConnectivityService();
  late StreamSubscription<List<ConnectivityResult>> _connectivitySubscription; // Add this

  @override
  void initState() {
    super.initState();
    _loadCartItems();
    _listenToConnectivity();
  }

  @override
  void dispose() {
    _connectivitySubscription.cancel(); // Cancel subscription in dispose()
    super.dispose();
  }

  void _listenToConnectivity() {
    _connectivitySubscription = _connectivityService.connectivityStream.listen((results) {
      if (!mounted) return; // Check if widget is still mounted

      bool newStatus = results.any((result) => result != ConnectivityResult.none);
      if (newStatus != _isOnline) {
        if (mounted) { // Check mounted before setState
          setState(() {
            _isOnline = newStatus;
          });
        }
        // If came back online, sync cart
        if (newStatus && mounted) {
          _syncPendingChanges();
        }
      }
    });
  }

  Future<void> _syncPendingChanges() async {
    if (!mounted) return; // Check if widget is still mounted
    
    final box = Hive.box<CartItem>('cartBox');
    final unsyncedItems = box.values.where((item) => !item.syncedWithApi).toList();
    
    for (var item in unsyncedItems) {
      try {
        await CartService.addToCartApi(item);
        item.syncedWithApi = true;
        
        final key = box.keys.firstWhere(
          (k) => box.get(k)?.productId == item.productId,
          orElse: () => null,
        );
        if (key != null) await box.put(key, item);
      } catch (e) {
        print("Failed to sync item ${item.productId}: $e");
      }
    }
  }

  Future<void> _loadCartItems() async {
    if (!mounted) return; // Check if widget is still mounted
    
    if (mounted) {
      setState(() => _isLoading = true);
    }
    
    try {
      // Use the isConnected() method instead of isOnline getter
      _isOnline = await _connectivityService.isConnected();
      
      if (_isOnline && mounted) {
        // Online: Load from API
        await _loadFromAPI();
      } else if (mounted) {
        // Offline: Load from local Hive
        await _loadFromLocalHive();
      }
    } catch (e) {
      print("Error loading cart items: $e");
      // Fallback to local storage
      if (mounted) {
        await _loadFromLocalHive();
        setState(() => _isOnline = false);
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _loadFromAPI() async {
    if (!mounted) return; // Check if widget is still mounted
    
    try {
      final apiItems = await CartService.getCartFromApi();
      
      if (mounted) {
        final mapped = apiItems.map((apiItem) {
          return Cart(
            id: apiItem.cartId ?? 0,
            quantity: apiItem.quantity,
            price: apiItem.price,
            amount: apiItem.price * apiItem.quantity,
            product: NestedProduct(
              id: apiItem.productId,
              alias: apiItem.productName,
              icon: apiItem.imageUrl,
            ),
          );
        }).toList();

        setState(() => _cartItems = mapped);
        
        await _syncLocalHiveWithApi(apiItems);
      }
    } catch (e) {
      print("Error loading from API: $e");
      throw e;
    }
  }

  Future<void> _loadFromLocalHive() async {
    if (!mounted) return; // Check if widget is still mounted
    
    final box = Hive.box<CartItem>('cartBox');
    final localItems = box.values.toList();
    
    final mapped = localItems.map((item) {
      return Cart(
        id: item.cartId ?? 0,
        quantity: item.quantity,
        price: item.price,
        amount: item.price * item.quantity,
        product: NestedProduct(
          id: item.productId,
          alias: item.productName,
          icon: item.imageUrl,
        ),
      );
    }).toList();
    
    if (mounted) {
      setState(() => _cartItems = mapped);
    }
  }

  Future<void> _syncLocalHiveWithApi(List<CartItem> apiItems) async {
    if (!mounted) return; // Check if widget is still mounted
    
    final box = Hive.box<CartItem>('cartBox');
    
    await box.clear();
    
    for (var item in apiItems) {
      final cartItem = CartItem(
        productId: item.productId,
        productName: item.productName,
        price: item.price,
        imageUrl: item.imageUrl,
        quantity: item.quantity,
        addedAt: DateTime.now(),
        syncedWithApi: true,
        cartId: item.cartId,
      );
      await box.add(cartItem);
    }
  }

  Future<void> _updateQuantity(int cartId, int newQuantity) async {
    if (newQuantity < 1 || !mounted) return; // Check if widget is still mounted
    
    try {
      if (_isOnline && mounted) {
        final response = await http.put(
          Uri.parse('$BASE_URL/Product/carts/$cartId'),
          headers: {
            'Authorization': 'Bearer ${await AuthService().getToken()}',
            'Content-Type': 'application/json',
          },
          body: jsonEncode({'quantity': newQuantity}),
        );

        if (response.statusCode != 200 && mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Failed to update quantity on server')),
          );
          return;
        }
      }
      
      if (!mounted) return; // Check if widget is still mounted
      
      final box = Hive.box<CartItem>('cartBox');
      
      final key = box.keys.firstWhere(
        (k) {
          final item = box.get(k);
          return item?.cartId == cartId;
        },
        orElse: () => null,
      );

      if (key != null) {
        final cartItem = box.get(key)!;
        cartItem.quantity = newQuantity;
        cartItem.amount = cartItem.price * newQuantity;
        
        if (!_isOnline) {
          cartItem.syncedWithApi = false;
        }
        
        await box.put(key, cartItem);
      }

      if (mounted) {
        setState(() {
          final index = _cartItems.indexWhere((item) => item.id == cartId);
          if (index != -1) {
            _cartItems[index].quantity = newQuantity;
            _cartItems[index].amount = _cartItems[index].price * newQuantity;
          }
        });
      }
      
    } catch (e) {
      print("Error updating quantity: $e");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${e.toString()}')),
        );
      }
    }
  }

  Future<void> _removeItem(int cartId) async {
    if (!mounted) return; // Check if widget is still mounted
    
    try {
      if (_isOnline && mounted) {
        await CartService.deleteCartItem(cartId);
      }
      
      final box = Hive.box<CartItem>('cartBox');
      
      final key = box.keys.firstWhere(
        (k) {
          final item = box.get(k);
          return item?.cartId == cartId;
        },
        orElse: () => null,
      );

      if (key != null) {
        await box.delete(key);
      }

      if (mounted) {
        setState(() {
          _cartItems.removeWhere((item) => item.id == cartId);
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Item removed successfully')),
        );
      }
      
    } catch (e) {
      print("Error removing item: $e");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to remove item: ${e.toString()}')),
        );
      }
    }
  }

  double _calculateTotal() {
    return _cartItems.fold(0.0, (sum, item) => sum + item.amount);
  }

  // Helper method to safely call setState
  void _safeSetState(VoidCallback callback) {
    if (mounted) {
      setState(callback);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('My Cart'),
        centerTitle: true,
        actions: [
          // Online/Offline indicator
          Icon(
            _isOnline ? Icons.wifi : Icons.wifi_off,
            color: _isOnline ? Colors.green : Colors.red,
          ),
          IconButton(
            icon: Icon(Icons.refresh),
            onPressed: _loadCartItems,
          ),
        ],
      ),
      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : _cartItems.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.shopping_cart_outlined, size: 64, color: Colors.grey),
                      SizedBox(height: 16),
                      Text('Your cart is empty',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      SizedBox(height: 8),
                      Text('Add some items to get started',
                          style: TextStyle(color: Colors.grey)),
                      if (!_isOnline)
                        Padding(
                          padding: const EdgeInsets.only(top: 16),
                          child: Text('(Offline Mode)',
                              style: TextStyle(color: Colors.orange)),
                        ),
                    ],
                  ),
                )
              : Column(
                  children: [
                    if (!_isOnline)
                      Container(
                        padding: EdgeInsets.all(8),
                        color: Colors.orange.shade100,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.wifi_off, size: 16, color: Colors.orange),
                            SizedBox(width: 8),
                            Flexible( //Use Flexible to prevent overflow
                              child: Text(
                                'Offline Mode - Changes sync when online',
                                style: TextStyle(
                                  color: Colors.orange.shade800,
                                  fontSize: 12,
                                ),
                                textAlign: TextAlign.center,
                                maxLines: 2,
                              ),
                            ),
                          ],
                        ),
                      ),
                    Expanded(
                      child: ListView.builder(
                        itemCount: _cartItems.length,
                        itemBuilder: (context, index) {
                          final item = _cartItems[index];
                          return _buildCartItem(item);
                        },
                      ),
                    ),
                    _buildCheckoutSection(),
                  ],
                ),
    );
  }

  Widget _buildCartItem(Cart item) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            _buildProductImage(item),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.product?.alias ?? 'No Name',
                      style: TextStyle(fontSize: 16, ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis),
                  SizedBox(height: 4),
                  Text('₹${item.amount.toStringAsFixed(2)}',
                      style: TextStyle(
                          fontSize: 14, color: Colors.green, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            _buildQuantityControls(item),
          ],
        ),
      ),
    );
  }

  Widget _buildProductImage(Cart item) {
    String iconPath = item.product!.icon.startsWith("/")
        ? item.product!.icon
        : "/${item.product!.icon}";

    String imageUrl = "$image_URL$iconPath";
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.grey[200],
      ),
      child: item.product != null && item.product!.icon.isNotEmpty
          ? ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                imageUrl,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Center(
                    child: CircularProgressIndicator(strokeWidth: 2),
                  );
                },
                errorBuilder: (context, error, stackTrace) {
                  return Center(
                    child: Icon(Icons.broken_image, size: 32),
                  );
                },
              ),
            )
          : Center(
              child: Icon(Icons.image_not_supported, size: 32),
            ),
    );
  }

  Widget _buildQuantityControls(Cart item) {
    return Column(
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: Icon(Icons.remove, size: 20),
              onPressed: () => _updateQuantity(item.id, item.quantity - 1),
              padding: EdgeInsets.zero,
              constraints: BoxConstraints(),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration:
                  BoxDecoration(border: Border.all(color: Colors.grey), borderRadius: BorderRadius.circular(4)),
              child: Text('${item.quantity}', style: TextStyle(fontWeight: FontWeight.w400)),
            ),
            IconButton(
              icon: Icon(Icons.add, size: 20),
              onPressed: () => _updateQuantity(item.id, item.quantity + 1),
              padding: EdgeInsets.zero,
              constraints: BoxConstraints(),
            ),
          ],
        ),
        SizedBox(height: 4),
        Text('₹${item.amount.toStringAsFixed(2)}',
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue[800], fontSize: 14)),
        TextButton(
          onPressed: () => _removeItem(item.id),
          child: Text('Remove', style: TextStyle(color: Colors.red)),
        ),
      ],
    );
  }

  Widget _buildCheckoutSection() {
    final totalAmount = _calculateTotal();

    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 15,
            offset: Offset(0, -3),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Text(
                "Price Details",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Total Items",
                  style: TextStyle(fontSize: 14, color: Colors.grey[700])),
              Text("${_cartItems.length}",
                  style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Colors.black)),
            ],
          ),

          SizedBox(height: 8),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Total Amount",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                "₹${totalAmount.toStringAsFixed(2)}",
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          SizedBox(height: 12),

          Container(
            padding: EdgeInsets.symmetric(vertical: 6),
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.check_circle, color: Colors.green, size: 18),
                SizedBox(width: 6),
                Flexible(
                  child: Text(
                    "You will save more on this order",
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Colors.green.shade700,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 14),

          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: _isOnline && mounted ? () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CheckoutScreen(
                      cartItems: _cartItems,
                      totalAmount: totalAmount,
                    ),
                  ),
                );
              } : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: _isOnline && mounted ? Color(0xFF2B2F73) : Colors.grey,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                _isOnline ? "Checkout" : "Checkout (Offline)",
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}