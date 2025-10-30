import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/about/models/product_model.dart';
import 'package:flutter_ecommerce_app/sevices/auth_service.dart';
import 'package:flutter_ecommerce_app/sevices/carthive.dart';
import 'package:flutter_ecommerce_app/sevices/cartsevice.dart';
import 'package:flutter_ecommerce_app/sevices/checkout%20_service.dart';

class CheckoutScreen extends StatefulWidget {
  final List<Cart> cartItems;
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
  List<CartItem> _cartItems = [];
  bool _loading = false;
  final AuthService _authService = AuthService();
  final OrderService _orderService = OrderService();
  

  @override
  void initState() {
    super.initState();
    _convertCartToCartItems();
    _checkAuthStatus();
  }

  /// ✅ Convert Cart objects to CartItem
  void _convertCartToCartItems() {
    final convertedItems = widget.cartItems.map((cart) {
      return CartItem(
        productId: cart.product?.id ?? cart.id,
        productName: cart.product?.alias ?? 'Unknown Product',
        price: cart.price,
        imageUrl: cart.product?.icon ?? '',
        quantity: cart.quantity,
       
        
        // amount: cart.amount,
        addedAt: DateTime.now(),
        syncedWithApi: false,
        
      );
    }).toList();

    setState(() {
      _cartItems = convertedItems;
    });

    print('🛒 Checkout Screen Loaded:');
    print('   - Original Cart Items: ${widget.cartItems.length}');
    print('   - Converted CartItems: ${_cartItems.length}');
    _cartItems.forEach((item) {
      print(
        '   - ${item.productName} x ${item.quantity} = ₹${item.price * item.quantity}',
      );
    });
  }

  /// ✅ Check Authentication Status
  Future<void> _checkAuthStatus() async {
    print('🔐 CHECKING AUTH STATUS:');
    final isLoggedIn = await _authService.isLoggedIn();
    final token = await _authService.getToken();

    

    print('   - Is logged in: $isLoggedIn');
    print('   - Token exists: ${token != null}');
    if (token != null) {
      print('   - Token length: ${token.length}');
      print(
        '   - Token preview: ${token.substring(0, min(20, token.length))}...',
      );
    }
  }

  /// ✅ Calculate Prices
  double _calculateSubtotal() {
    return _cartItems.fold(
      0.0,
      (sum, item) => sum + (item.price * item.quantity),
    );
  }

  double _calculateTax() {
    return _calculateSubtotal() * 0.18; // 18% GST
  }

  double _calculateTotal() {
    return _calculateSubtotal() + _calculateTax();
  }

  /// ✅ Place Order Method
  Future<void> _placeOrder() async {
    if (_cartItems.isEmpty) {
      _showError('Your cart is empty');
      return;
    }

    setState(() => _loading = true);

    try {
      print('🔄 ORDER PROCESS INITIATED');

      // Check authentication
      final isLoggedIn = await _authService.isLoggedIn();
      if (!isLoggedIn) {
        _showError('Please login to place order');
        setState(() => _loading = false);
        return;
      }

      final token = await _authService.getToken();
      if (token == null) {
        _showError('Authentication failed. Please login again.');
        setState(() => _loading = false);
        return;
      }

      // Calculate totals
      final subtotal = _calculateSubtotal();
      final tax = _calculateTax();
      final total = _calculateTotal();

      print('💰 ORDER CALCULATIONS:');
      print('   - Items: ${_cartItems.length}');
      print('   - Subtotal: ₹${subtotal.toStringAsFixed(2)}');
      print('   - Tax (18%): ₹${tax.toStringAsFixed(2)}');
      print('   - Total: ₹${total.toStringAsFixed(2)}');

      // Show confirmation dialog
      final shouldProceed = await _showOrderConfirmation(total);
      if (!shouldProceed) {
        setState(() => _loading = false);
        return;
      }

      // Create sales order via API
      final result = await _orderService.createSalesOrder(
        token: token,
        cartItems: _cartItems,
        subtotal: subtotal,
        tax: tax,
        total: total,
      );

      setState(() => _loading = false);

      if (result['success'] == true) {
        await _handleOrderSuccess(result);
      } else {
        await _handleOrderFailure(result);
      }
    } catch (e) {
      setState(() => _loading = false);
      print('❌ ORDER EXCEPTION: $e');
      _showError('Order failed: $e');
    }
  }

  /// ✅ Show Order Confirmation Dialog
  Future<bool> _showOrderConfirmation(double total) async {
    return await showDialog<bool>(
          context: context,
          barrierDismissible: false,
          builder: (context) => AlertDialog(
            title: const Text('Confirm Order'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Total Amount: ₹${total.toStringAsFixed(2)}'),
                const SizedBox(height: 8),
                Text('Items: ${_cartItems.length}'),
                const SizedBox(height: 16),
                const Text('Are you sure you want to place this order?'),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () => Navigator.of(context).pop(true),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2B2F73),
                ),
                child: const Text('Confirm Order',style: TextStyle(color: Colors.white),),
              ),
            ],
          ),
        ) ??
        false;
  }

  /// ✅ Handle Order Success
 
Future<void> _handleOrderSuccess(Map<String, dynamic> result) async {
  // Clear cart after successful order
  await CartService.clearCart();

  // Show success dialog
  await showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) => AlertDialog(
       content: Column(
  mainAxisSize: MainAxisSize.min,
  crossAxisAlignment: CrossAxisAlignment.center, // center the icon
  children: [
    const Icon(
      Icons.check_circle,
      color: Colors.green,
      size: 60,
    ),
    const SizedBox(height: 10),
    const Text(
      'Order Successful!',
      style: TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 18,
        color: Colors.green,
      ),
    ),
    const SizedBox(height: 16),
    // Left-aligned text block
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Your order has been placed successfully.'),
        if (result['orderNumber'] != null) ...[
          const SizedBox(height: 8),
          Text(
            'Order #: ${result['orderNumber']}',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
        if (result['orderId'] != null) ...[
          const SizedBox(height: 4),
          Text('Order ID: ${result['orderId']}'),
        ],
        const SizedBox(height: 16),
        const Text('Thank you for your purchase!'),
      ],
    ),
  ],
),

      actions: [
        ElevatedButton(
          onPressed: () {
            // Close dialog and navigate back to home
            Navigator.of(context).popUntil((route) => route.isFirst);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF2B2F73),
          ),
          child: const Text(
            'Continue Shopping',
            style: TextStyle(color: Colors.white),
          ),
        ),
      ],
    ),
  );
}


  /// ✅ Handle Order Failure
  Future<void> _handleOrderFailure(Map<String, dynamic> result) async {
    final errorType = result['error'];
    final message = result['message'];

    print('❌ ORDER FAILED: $errorType - $message');

    if (errorType == 'UNAUTHORIZED') {
      // Logout and redirect to login
      await _authService.logout();
      _showError('Session expired. Please login again.');

      // Optionally navigate to login page
      // Navigator.push(context, MaterialPageRoute(builder: (context) => LoginPage()));
    } else if (errorType == 'BAD_REQUEST') {
      _showError('Invalid order data. Please check your items and try again.');
    } else {
      _showError(message);
    }
  }

  /// ✅ Show Error Message
  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 5),
        action: SnackBarAction(label: 'OK', onPressed: () {}),
      ),
    );
  }

  /// ✅ Show Success Message
  void _showSuccess(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  /// ✅ Build Cart Item Widget
  Widget _buildCartItem(CartItem item) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      elevation: 2,
      child: ListTile(
        leading: Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: Colors.grey[200],
          ),
          child: item.imageUrl.isNotEmpty
              ? ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    item.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.shopping_bag, size: 30),
                  ),
                )
              : const Icon(Icons.shopping_bag, size: 30),
        ),
        title: Text(
          item.productName,
          style: const TextStyle(fontWeight: FontWeight.bold),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Quantity: ${item.quantity}'),
            Text('Price: ₹${item.price.toStringAsFixed(2)} each'),
          ],
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '₹${(item.price * item.quantity).toStringAsFixed(2)}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Colors.green,
              ),
            ),
            Text(
              '${item.quantity} × ₹${item.price.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  /// ✅ Build Price Breakdown
  Widget _buildPriceBreakdown() {
    final subtotal = _calculateSubtotal();
    final tax = _calculateTax();
    final total = _calculateTotal();

    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildPriceRow('Subtotal', subtotal),
          _buildPriceRow('Tax (18% GST)', tax),
          const Divider(),
          _buildPriceRow('Total Amount', total, isTotal: true),
        ],
      ),
    );
  }

  /// ✅ Build Price Row
  Widget _buildPriceRow(String label, double amount, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isTotal ? 16 : 14,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: isTotal ? Colors.black : Colors.grey[700],
            ),
          ),
          Text(
            '₹${amount.toStringAsFixed(2)}',
            style: TextStyle(
              fontSize: isTotal ? 18 : 14,
              fontWeight: FontWeight.bold,
              color: isTotal ? Color(0xFF2B2F73) : Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  /// ✅ Main Build Method
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout'),
        centerTitle: true,
        backgroundColor: const Color(0xFF2B2F73),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: _cartItems.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.shopping_cart_outlined,
                    size: 64,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Your cart is empty',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Add some items to checkout',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            )
          : Column(
              children: [
                // Header
                Container(
                  padding: const EdgeInsets.all(16),

                  child: Row(
                    children: [
                      const Icon(
                        Icons.shopping_bag,
                        color: Colors.black,
                        size: 24,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Order Summary (${_cartItems.length} items)',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),

                // Cart Items List
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        const SizedBox(height: 8),
                        ..._cartItems.map(_buildCartItem).toList(),
                        const SizedBox(height: 16),
                        _buildPriceBreakdown(),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),

                // Checkout Button Section
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border(
                      top: BorderSide(color: Colors.grey.shade300),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 8,
                        offset: const Offset(0, -2),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      // Order Summary
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Total:',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              '₹${_calculateTotal().toStringAsFixed(2)}',
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF2B2F73),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Place Order Button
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
                            elevation: 2,
                          ),
                          child: _loading
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.shopping_cart_checkout,
                                      size: 20,
                                    ),
                                    SizedBox(width: 8),
                                    Text(
                                      'Place Order',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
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
