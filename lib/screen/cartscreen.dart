import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/about/models/product_model.dart';
import 'package:flutter_ecommerce_app/screen/checkout_screen.dart';
import 'package:flutter_ecommerce_app/sevices/carthive.dart';
import 'package:flutter_ecommerce_app/sevices/cartsevice.dart';
import 'package:flutter_ecommerce_app/token.dart';
import 'package:hive/hive.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  List<Cart> _cartItems = [];

  @override
  void initState() {
    super.initState();
    _loadCartItems();
  }

  void _loadCartItems() {
    // Hive or CartService data fetch
    final items = CartService.getCartItems()
        .map((item) => Cart(
              id: item.productId,
              quantity: item.quantity,
              price: item.price,
              amount: item.amount,

              product: NestedProduct(
                id: item.productId,
                alias: item.productName,
                icon: item.imageUrl,
              ),
            ))
        .toList();

    setState(() {
      _cartItems = items;
    });
  }

  void _removeItem(int cartId) async {
    final box = Hive.box<CartItem>('cartBox');
    final key = box.keys.firstWhere(
      (k) => box.get(k)?.productId == cartId,
      orElse: () => null,
    );

    if (key != null) {
      await box.delete(key);
      setState(() {
        _cartItems.removeWhere((item) => item.id == cartId);
      });
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Item removed')));
    }
  }

  void _updateQuantity(int cartId, int newQuantity) async {
    if (newQuantity < 1) return;

    final box = Hive.box<CartItem>('cartBox');
    final key = box.keys.firstWhere(
      (k) => box.get(k)?.productId == cartId,
      orElse: () => null,
    );

    if (key != null) {
      final cartItem = box.get(key)!;
      cartItem.quantity = newQuantity;
      cartItem.amount = cartItem.price * newQuantity;
      await box.put(key, cartItem);

      setState(() {
        final index = _cartItems.indexWhere((item) => item.id == cartId);
        if (index != -1) {
          _cartItems[index].quantity = newQuantity;
          _cartItems[index].amount = cartItem.amount;
        }
      });
    }
  }

  double _calculateTotal() {
    return _cartItems.fold(0, (sum, item) => sum + item.amount);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shopping Cart'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.refresh),
            onPressed: _loadCartItems,
          )
        ],
      ),
      body: _cartItems.isEmpty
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
                ],
              ),
            )
          : Column(
              children: [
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
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis),
                  SizedBox(height: 4),
                  Text('₹${item.amount.toStringAsFixed(2)}',
                      style: TextStyle(
                          fontSize: 16, color: Colors.green, fontWeight: FontWeight.bold)),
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
    return Container(
      width: 80,
      height: 80,
      decoration:
          BoxDecoration(borderRadius: BorderRadius.circular(8), color: Colors.grey[200]),
      child: item.product != null && item.product!.icon.isNotEmpty
          ? ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: CachedNetworkImage(
                imageUrl: item.product!.icon,
                fit: BoxFit.cover,
                placeholder: (context, url) => Center(
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
                errorWidget: (context, url, error) => Center(
                  child: Icon(Icons.broken_image, size: 32),
                ),
              ),
            )
          : Center(child: Icon(Icons.image_not_supported, size: 32)),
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
              child: Text('${item.quantity}', style: TextStyle(fontWeight: FontWeight.bold)),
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
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue[800])),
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
          border: Border(top: BorderSide(color: Colors.grey[300]!)),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, -2))]),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Total Items:', style: TextStyle(fontSize: 16)),
              Text('${_cartItems.length}',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
          SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Total Amount:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text('₹${totalAmount.toStringAsFixed(2)}',
                  style: TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold, color: Colors.green[700])),
            ],
          ),
          SizedBox(height: 12),
         SizedBox(
  width: double.infinity,
  child: ElevatedButton(
    onPressed: () {
      // Navigate to CheckoutScreen
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) =>  CheckoutScreen(  cartItems: _cartItems,
                    totalAmount: totalAmount,)),
      );
    },
    style: ElevatedButton.styleFrom(
      padding: EdgeInsets.symmetric(vertical: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10), // ✅ Correct
      ),
      backgroundColor: Color(0xFF2B2F73),
    ),
    child: Text(
      'Proceed to Checkout',
      style: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    ),
  ),
),
        ]
      )
    );
  }}