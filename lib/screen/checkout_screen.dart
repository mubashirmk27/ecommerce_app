// import 'package:flutter/material.dart';
// import 'package:flutter_ecommerce_app/about/checkout_model.dart';
// import 'package:flutter_ecommerce_app/about/models/bseum.dart';
// import 'package:flutter_ecommerce_app/about/models/product_model.dart';
// import 'package:flutter_ecommerce_app/screen/build_homemenuwidget.dart';
// import 'package:flutter_ecommerce_app/sevices/auth_service.dart';
// import 'package:flutter_ecommerce_app/sevices/carthive.dart';

// import 'package:flutter_ecommerce_app/sevices/checkout%20_service.dart';
// import 'package:lottie/lottie.dart';

// class CheckoutScreen extends StatefulWidget {
//   final List<Cart> cartItems;
//   final double totalAmount;

//   const CheckoutScreen({
//     super.key,
//     required this.cartItems,
//     required this.totalAmount,
//   });

//   @override
//   State<CheckoutScreen> createState() => _CheckoutScreenState();
// }

// class _CheckoutScreenState extends State<CheckoutScreen> {
//   List<CartItem> _cartItems = [];
//   bool _loading = false;
//   final AuthService _authService = AuthService();
//   final OrderService _orderService = OrderService();
//   NewAddress? _selectedAddress;

//   @override
//   void initState() {
//     super.initState();
//     _convertCartToCartItems();
//     _checkAuthStatus();
//   }

//   void _convertCartToCartItems() {
//     _cartItems = widget.cartItems.map((cart) {
//       return CartItem(
//         productId: cart.product?.id ?? cart.id,
//         productName: cart.product?.alias ?? 'Unknown Product',
//         price: cart.price,
//         imageUrl: cart.product?.icon ?? '',
//         quantity: cart.quantity,
//         // baseUom: cart.baseUom,
//         // isBatch: false,
//         addedAt: DateTime.now(),
//         syncedWithApi: false,
//       );
//     }).toList();
//   }

//   Future<void> _checkAuthStatus() async {
//     final isLoggedIn = await _authService.isLoggedIn();
//     final token = await _authService.getToken();
//     debugPrint('Logged in: $isLoggedIn, Token exists: ${token != null}');
//   }

//   double _calculateTotal() {
//     return _cartItems.fold(0.0, (sum, item) => sum + (item.price * item.quantity));
//   }

//   Future<void> _placeOrder() async {
//     if (_cartItems.isEmpty) {
//       _showError('Your cart is empty');
//       return;
//     }

//     if (_selectedAddress == null) {
//       _showError('Please add delivery address');
//       return;
//     }

//     setState(() => _loading = true);

//     try {
//       final isLoggedIn = await _authService.isLoggedIn();
//       final token = await _authService.getToken();

//       if (!isLoggedIn || token == null) {
//         _showError('Please login to place order');
//         setState(() => _loading = false);
//         return;
//       }

//       final total = _calculateTotal();

//       // Prepare checkout request
//       final checkoutRequest = CheckoutRequest(
//         date: DateTime.now(),
//         newAddress: _selectedAddress,
//         description: 'Order from Flutter app',
//         discount: '0',
//         amount: total.toString(),
//         status: 'Pending',
//         details: _cartItems
//             .map((item) => Detail(
//                   product: item.productId,
//                   // unit: item.baseUom.id,

//                     quantity: item.quantity,
//                   price: item.price.toString(),
//                   total: (item.price * item.quantity).toString(),
//                 ))
//             .toList(),
//       );

//       // Send to API
//       final result = await _orderService.createSalesOrder( 
//         cartItems: _cartItems,
//         subtotal: total,
//         tax: 0,
//         total: total,
//         status: 'Pending',
//          selectedAddress: _selectedAddress,
//       );

//       setState(() => _loading = false);

//       if (result['success'] == true) {
//         await _handleOrderSuccess(result);
//       } else {
//         await _handleOrderFailure(result);
//       }
//     } catch (e) {
//       setState(() => _loading = false);
//       _showError('Order failed: $e');
//     }
//   }

//   void _showError(String message) {
//     ScaffoldMessenger.of(context)
//         .showSnackBar(SnackBar(content: Text(message), backgroundColor: Colors.red));
//   }

//   Future<void> _handleOrderSuccess(Map<String, dynamic> result) async {

//     await showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (context) => AlertDialog(
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//              Lottie.network(
//             'https://lottie.host/a3946598-a8ea-463c-a3f1-6a833199f034/iZq8knDRac.json',
//             width: 200,
//             height: 200,
//            repeat: false
           
//           ),
//              SizedBox(height: 10),
//             Text(
//               'Order Successful!',
//               style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
//             ),
//             const SizedBox(height: 16),
//             if (result['orderNumber'] != null)
//               Text('Order #: ${result['orderNumber']}'),
//             if (result['orderId'] != null)
//               Text('Order ID: ${result['orderId']}'),
//           ],
//         ),
//         actions: [
//           SizedBox(
//               width: double.infinity,
//               child: ElevatedButton(
//                 onPressed: () =>
//                     Navigator.push(context,MaterialPageRoute(builder: (context)=>BuildHomeMenu())),
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: const Color(0xFF2B2F73),
//                   padding: const EdgeInsets.symmetric(vertical: 10),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                 ),
//                 child: const Text(
//                   'Continue',
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 14,
//                   ),
//                 )))
//         ],
//       ),
//     );
//   }

//   Future<void> _handleOrderFailure(Map<String, dynamic> result) async {
//     final errorType = result['error'];
//     final message = result['message'] ?? 'Something went wrong.';
//     if (errorType == 'UNAUTHORIZED') {
//       await _authService.logout();
//       _showError('Session expired. Please login again.');
//     } else {
//       _showError(message);
//     }
//   }
// Widget _buildCartItem(CartItem item) {
//   return Container(
//     margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//     child: Card(
//       elevation: 2,
//       shadowColor: Colors.black26,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
//       child: Padding(
//         padding: const EdgeInsets.all(14),
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             // --- Product Image ---
//             ClipRRect(
//               borderRadius: BorderRadius.circular(12),
//               child: item.imageUrl.isNotEmpty
//                   ? Image.network(
//                       item.imageUrl,
//                       width: 100,
//                       height: 100,
//                       fit: BoxFit.cover,
//                     )
//                   : Container(
//                       width: 100,
//                       height: 100,
//                       color: Colors.grey[200],
//                       child: const Icon(Icons.shopping_bag,
//                           size: 45, color: Colors.black45),
//                     ),
//             ),

//             const SizedBox(width: 16),

//             // --- Product Details ---
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
             
//                   Text(
//                     item.productName,
//                     style: const TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.w600,
//                       color: Colors.black87,
//                     ),
//                     maxLines: 1,
//                     overflow: TextOverflow.ellipsis,
//                   ),

//                   const SizedBox(height: 6),
//                   Text(
//                     '₹${item.price.toStringAsFixed(2)}',
//                     style: const TextStyle(
//                       fontSize: 15,
//                       color: Colors.green,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),

//                   const SizedBox(height: 8),

//                   // Quantity
//                   Text(
//                     'Qty: ${item.quantity}',
//                     style: const TextStyle(fontSize: 14, color: Colors.grey),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     ),
//   );
// }


// // -------------------- Address Section --------------------
// Widget _buildAddressSection() {
 
//   final List<NewAddress> savedAddresses = [
//     NewAddress(
//       address: "Mubashir House, Kodumunda, Kerala",
//       contact: 8592947938,
//       type: "Home",
//     ),
//     NewAddress(
//       address: "Erguo Office, Calicut Beach, Kerala",
//       contact: 9876501234,
//       type: "Office",
//     ),
//   ];

//   // If no address selected, set default as first one
//   _selectedAddress ??= savedAddresses.first;

//   return Container(
//     margin: const EdgeInsets.all(16),
//     padding: const EdgeInsets.all(14),
//     decoration: BoxDecoration(
//       color: Colors.white,
//       borderRadius: BorderRadius.circular(12),
//       boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5)],
//     ),
//     child: Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 _selectedAddress!.type,
//                 style: const TextStyle(
//                     fontWeight: FontWeight.bold, fontSize: 16),
//               ),
//               const SizedBox(height: 4),
//               Text(_selectedAddress!.address,
//                   style: const TextStyle(fontSize: 15)),
//               const SizedBox(height: 4),
//               Text('📞 ${_selectedAddress!.contact}',
//                   style: const TextStyle(color: Colors.grey)),
//             ],
//           ),
//         ),

//         // Popup menu button (⋮)
//         PopupMenuButton<String>(
//           icon: const Icon(Icons.more_vert, color: Colors.black54),
//           onSelected: (value) {
//             if (value == 'Home') {
//               setState(() => _selectedAddress = savedAddresses[0]);
//             } else if (value == 'Office') {
//               setState(() => _selectedAddress = savedAddresses[1]);
//             } else if (value == 'New') {
//               _showAddressDialog(editing: false);
//             } else if (value == 'Edit') {
//               _showAddressDialog(editing: true);
//             }
//           },
//           itemBuilder: (context) => [
//             const PopupMenuItem(value: 'Home', child: Text('Use Home Address')),
//             const PopupMenuItem(value: 'Office', child: Text('Use Office Address')),
//             const PopupMenuItem(value: 'New', child: Text('Add New Address')),
//             const PopupMenuDivider(),
//             const PopupMenuItem(value: 'Edit', child: Text('Edit Current Address')),
//           ],
//         ),
//       ],
//     ),
//   );
// }

// // -------------------- Address Dialog --------------------
// void _showAddressDialog({bool editing = false}) {
//   final formKey = GlobalKey<FormState>();
//   final addressController = TextEditingController(
//       text: editing ? _selectedAddress?.address ?? '' : '');
//   final contactController = TextEditingController(
//       text: editing ? _selectedAddress?.contact.toString() ?? '' : '');
//   String type = editing ? _selectedAddress?.type ?? 'Home' : 'Home';

//   showDialog(
//     context: context,
//     builder: (context) => AlertDialog(
//       title: Text(editing ? 'Edit Address' : 'Add New Address'),
//       content: Form(
//         key: formKey,
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             TextFormField(
//               controller: addressController,
//               decoration: const InputDecoration(
//                   labelText: 'Full Address', border: OutlineInputBorder()),
//               validator: (val) =>
//                   val == null || val.isEmpty ? 'Enter address' : null,
//             ),
//             const SizedBox(height: 10),
//             TextFormField(
//               controller: contactController,
//               keyboardType: TextInputType.phone,
//               decoration: const InputDecoration(
//                   labelText: 'Contact Number', border: OutlineInputBorder()),
//               validator: (val) =>
//                   val == null || val.isEmpty ? 'Enter contact number' : null,
//             ),
//             const SizedBox(height: 10),
//             DropdownButtonFormField<String>(
//               value: type,
//               decoration: const InputDecoration(
//                   labelText: 'Address Type', border: OutlineInputBorder()),
//               items: ['Home', 'Office', 'Other']
//                   .map((e) =>
//                       DropdownMenuItem(value: e, child: Text(e)))
//                   .toList(),
//               onChanged: (val) => type = val ?? 'Home',
//             ),
//           ],
//         ),
//       ),
//       actions: [
//         TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('Cancel')),
//         ElevatedButton(
//           style: ElevatedButton.styleFrom(
//             backgroundColor: const Color(0xFF2B2F73),
//           ),
//           onPressed: () {
//             if (formKey.currentState!.validate()) {
//               setState(() {
//                 _selectedAddress = NewAddress(
//                   address: addressController.text,
//                   contact: int.parse(contactController.text),
//                   type: type,
//                 );
//               });
//               Navigator.pop(context);
//             }
//           },
//           child: Text(editing ? 'Update' : 'Add'),
//         ),
//       ],
//     ),
//   );
// }


//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Checkout', style: TextStyle(color: Colors.white)),
//         centerTitle: true,
//         backgroundColor: const Color(0xFF2B2F73),
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.white),
//           onPressed: () => Navigator.pop(context),
//         ),
//       ),
//       body: _cartItems.isEmpty
//           ? const Center(child: Text('Your cart is empty', style: TextStyle(fontSize: 18)))
//           : Column(
//               children: [
//                 _buildAddressSection(),
//                 Expanded(
//                   child: ListView.builder(
//                     itemCount: _cartItems.length,
//                     itemBuilder: (context, index) => _buildCartItem(_cartItems[index]),
//                   ),
//                 ),
//                 Container(
//                   padding: const EdgeInsets.all(16),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     boxShadow: [
//                       BoxShadow(color: Colors.black12, blurRadius: 10, offset: const Offset(0, -2)),
//                     ],
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text('Total: ₹${_calculateTotal().toStringAsFixed(2)}',
//                           style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//                       ElevatedButton(
//                         onPressed: _loading ? null : _placeOrder,
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: const Color(0xFF2B2F73),
//                           padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
//                           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                         ),
//                         child: _loading
//                             ? const SizedBox(
//                                 width: 20,
//                                 height: 20,
//                                 child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
//                               )
//                             : const Text('Place Order', style: TextStyle(color: Colors.white)),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/about/checkout_model.dart';
import 'package:flutter_ecommerce_app/about/models/product_model.dart';
import 'package:flutter_ecommerce_app/screen/build_homemenuwidget.dart';
import 'package:flutter_ecommerce_app/sevices/auth_service.dart';
import 'package:flutter_ecommerce_app/sevices/checkout%20_service.dart';

import 'package:lottie/lottie.dart';
import 'package:flutter_ecommerce_app/secrets.dart';

class CheckoutScreen extends StatefulWidget {
  final List<Cart> cartItems; // API Cart objects
  final double totalAmount;

  const CheckoutScreen({
    super.key,
    required this.cartItems,
    required this.totalAmount,
  });

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  List<Cart> _cartItems = []; // Use Cart objects directly
  bool _loading = false;
  final AuthService _authService = AuthService();
  final OrderService _orderService = OrderService();
  NewAddress? _selectedAddress;

  @override
  void initState() {
    super.initState();
    // Directly use API Cart objects - NO conversion to CartItem
    _cartItems = widget.cartItems;
    _loadSavedAddresses();
    _checkAuthStatus();
  }

  void _loadSavedAddresses() {
    final List<NewAddress> savedAddresses = [
      NewAddress(
        address: "Mubashir House, Kodumunda, Kerala",
        contact: 8592947938,
        type: "Home",
      ),
      NewAddress(
        address: "Erguo Office, Calicut Beach, Kerala",
        contact: 9876501234,
        type: "Office",
      ),
    ];

    _selectedAddress = savedAddresses.first;
  }

  Future<void> _checkAuthStatus() async {
    final isLoggedIn = await _authService.isLoggedIn();
    final token = await _authService.getToken();
    debugPrint('Logged in: $isLoggedIn, Token exists: ${token != null}');
  }

  double _calculateTotal() {
    return _cartItems.fold(0.0, (sum, item) => sum + item.amount);
  }

  Future<void> _placeOrder() async {
    if (_cartItems.isEmpty) {
      _showError('Your cart is empty');
      return;
    }

    if (_selectedAddress == null) {
      _showError('Please add delivery address');
      return;
    }

    setState(() => _loading = true);

    try {
      final isLoggedIn = await _authService.isLoggedIn();
      final token = await _authService.getToken();

      if (!isLoggedIn || token == null) {
        _showError('Please login to place order');
        setState(() => _loading = false);
        return;
      }

      final total = _calculateTotal();

      // Prepare checkout request using Cart objects
      final checkoutRequest = CheckoutRequest(
        date: DateTime.now(),
        newAddress: _selectedAddress,
        description: 'Order from Flutter app',
        discount: '0',
        amount: total.toString(),
        status: 'Pending',
        details: _cartItems
            .map((cart) => Detail(
                  product: cart.product?.id ?? cart.id,
                  quantity: cart.quantity,
                  price: cart.price.toString(),
                  total: cart.amount.toString(),
                ))
            .toList(),
      );

      // Send to API using Cart objects
      final result = await _orderService.createSalesOrderFromCart(
        cartItems: _cartItems, // Pass Cart objects, not CartItem
        total: total,
        selectedAddress: _selectedAddress,
      );

      setState(() => _loading = false);

      if (result['success'] == true) {
        await _handleOrderSuccess(result);
      } else {
        await _handleOrderFailure(result);
      }
    } catch (e) {
      setState(() => _loading = false);
      _showError('Order failed: $e');
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  Future<void> _handleOrderSuccess(Map<String, dynamic> result) async {
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Lottie.network(
              'https://lottie.host/a3946598-a8ea-463c-a3f1-6a833199f034/iZq8knDRac.json',
              width: 200,
              height: 200,
              repeat: false,
            ),
            const SizedBox(height: 10),
            Text(
              'Order Successful!',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 16),
            if (result['orderNumber'] != null)
              Text('Order #: ${result['orderNumber']}'),
            if (result['orderId'] != null)
              Text('Order ID: ${result['orderId']}'),
          ],
        ),
        actions: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => BuildHomeMenu()),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2B2F73),
                padding: const EdgeInsets.symmetric(vertical: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                'Continue',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _handleOrderFailure(Map<String, dynamic> result) async {
    final errorType = result['error'];
    final message = result['message'] ?? 'Something went wrong.';
    if (errorType == 'UNAUTHORIZED') {
      await _authService.logout();
      _showError('Session expired. Please login again.');
    } else {
      _showError(message);
    }
  }

  Widget _buildCartItem(Cart item) {
    // Build image URL
    String imageUrl = '';
    if (item.product?.icon?.isNotEmpty == true) {
      String iconPath = item.product!.icon.startsWith('/') 
          ? item.product!.icon 
          : '/${item.product!.icon}';
      imageUrl = '$image_URL$iconPath';
    }

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            // Product Image
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Colors.grey[100],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: imageUrl.isNotEmpty
                    ? Image.network(
                        imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(Icons.shopping_bag, size: 40, color: Colors.grey),
                      )
                    : const Icon(Icons.shopping_bag, size: 40, color: Colors.grey),
              ),
            ),
            const SizedBox(width: 12),
            // Product Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.product?.alias ?? 'Unknown Product',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        'Price: ₹${item.price.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        'Qty: ${item.quantity}',
                        style: const TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Total: ₹${item.amount.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Colors.blue,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddressSection() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.location_on, color: Colors.blue),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _selectedAddress?.type ?? 'Delivery Address',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _selectedAddress?.address ?? 'Select delivery address',
                  style: const TextStyle(fontSize: 14),
                ),
                if (_selectedAddress?.contact != null)
                  Text(
                    'Contact: ${_selectedAddress!.contact}',
                    style: const TextStyle(fontSize: 14, color: Colors.grey),
                  ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: _showAddressDialog,
          ),
        ],
      ),
    );
  }

  void _showAddressDialog() {
    final formKey = GlobalKey<FormState>();
    final addressController = TextEditingController(
      text: _selectedAddress?.address ?? '',
    );
    final contactController = TextEditingController(
      text: _selectedAddress?.contact?.toString() ?? '',
    );
    String type = _selectedAddress?.type ?? 'Home';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delivery Address'),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: addressController,
                decoration: const InputDecoration(
                  labelText: 'Full Address',
                  border: OutlineInputBorder(),
                ),
                validator: (val) =>
                    val == null || val.isEmpty ? 'Enter address' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: contactController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'Contact Number',
                  border: OutlineInputBorder(),
                ),
                validator: (val) =>
                    val == null || val.isEmpty ? 'Enter contact number' : null,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: type,
                decoration: const InputDecoration(
                  labelText: 'Address Type',
                  border: OutlineInputBorder(),
                ),
                items: ['Home', 'Office', 'Other']
                    .map((e) => DropdownMenuItem(
                          value: e,
                          child: Text(e),
                        ))
                    .toList(),
                onChanged: (val) => type = val ?? 'Home',
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2B2F73),
            ),
            onPressed: () {
              if (formKey.currentState!.validate()) {
                setState(() {
                  _selectedAddress = NewAddress(
                    address: addressController.text,
                    contact: int.parse(contactController.text),
                    type: type,
                  );
                });
                Navigator.pop(context);
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout',style: TextStyle(color: Colors.white),),
        centerTitle: true,
        backgroundColor: const Color(0xFF2B2F73),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back,color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          // Address Section
          _buildAddressSection(),
          
          // Cart Items
          Expanded(
            child: _cartItems.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.shopping_cart_outlined, size: 64, color: Colors.grey),
                        SizedBox(height: 16),
                        Text(
                          'Your cart is empty',
                          style: TextStyle(fontSize: 18, color: Colors.grey),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: _cartItems.length,
                    itemBuilder: (context, index) => _buildCartItem(_cartItems[index]),
                  ),
          ),
          
          // Total and Checkout Button
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Colors.grey[300]!)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Subtotal',
                      style: TextStyle(fontSize: 16),
                    ),
                    Text(
                      '₹${_calculateTotal().toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Items',
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                    Text(
                      '${_cartItems.length} items',
                      style: const TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _loading ? null : _placeOrder,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2B2F73),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: _loading
                        ? const SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : const Text(
                            'Place Order',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}