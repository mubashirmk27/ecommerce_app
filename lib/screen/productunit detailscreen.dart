// lib/screens/product_screen.dart
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/about/models/product_model.dart';
import 'package:flutter_ecommerce_app/screen/cartscreen.dart';
import 'package:flutter_ecommerce_app/screen/loginpage.dart';
import 'package:flutter_ecommerce_app/secrets.dart';
import 'package:flutter_ecommerce_app/sevices/auth_service.dart';
import 'package:flutter_ecommerce_app/sevices/carthive.dart';
import 'package:flutter_ecommerce_app/sevices/cartsevice.dart';
import 'package:http/http.dart' as http;

class ProductScreen extends StatefulWidget {
  final int productId;
  // optionally pass token; if not passed it'll use the hardcoded token below
  final String? token;

  const ProductScreen({super.key, required this.productId, this.token});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  late Future<Product> _productDetailFuture;
  int _quantity = 1;
  
  int _carouselIndex = 0;

  // fallback token (you can replace or pass token via constructor)
  static const String _defaultToken =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ0b2tlbl90eXBlIjoiYWNjZXNzIiwiZXhwIjoxNzU4NjA2MDAzLCJpYXQiOjE3NTg1MTk2MDMsImp0aSI6ImMwMjYwYjk5OTQxNjQ0Nzc5NjRhYzEzYTI5ZmJhMWRiIiwidXNlcl9pZCI6IjE2In0.MDK_1C85Y2vUyiSzyPVk6168NfPzQWfPjqyPIkyOV9s';
void _debugAuthStatus() async {
  final authService = AuthService();
  final isLoggedIn = await authService.isLoggedIn();
  final token = await authService.getToken();
  final userId = await authService.getUserId();
  
  print("=== AUTH DEBUG ===");
  print("Is logged in: $isLoggedIn");
  print("Token exists: ${token != null}");
  print("Token length: ${token?.length ?? 0}");
  print("User ID: $userId");
  print("Widget token: ${widget.token}");
  print("==================");
}
  @override
  void initState() {
    super.initState();
      _debugAuthStatus(); 
    
    _productDetailFuture = fetchProduct(widget.productId);
  }
   
  Future<Product> fetchProduct(int id) async {
    final token = widget.token ?? _defaultToken;
    final uri = Uri.parse('$BASE_URL/Home/products/$id');

    try {
      final response = await http.get(uri, headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      });

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data is Map<String, dynamic>) {
          return Product.fromJson(data);
        } else {
          // sometimes API wraps object inside another key
          // attempt to find a map inside
          if (data is List && data.isNotEmpty && data.first is Map) {
            return Product.fromJson(data.first as Map<String, dynamic>);
          }
          throw Exception('Unexpected product response format');
        }
      } else {
        throw Exception('Failed to load product details (status ${response.statusCode})');
      }
    } catch (e) {
      // keep the error for UI (no rethrow that crashes without UI handling)
      throw Exception('Error fetching product: $e');
    }
  }

  void _increaseQuantity() => setState(() => _quantity++);

  void _decreaseQuantity() {
    if (_quantity > 1) setState(() => _quantity--);
  }

// REPLACE this method in your ProductScreen:
Future<bool> _isUserLoggedIn() async {
  final authService = AuthService();
  return await authService.isLoggedIn();
}
void _addToCart(Product product) async {
  print("🛒 ADD TO CART: ${product.alias} id=${product.id}");

  // 1. Check if user is logged in using AuthService
  final authService = AuthService();
  final isLoggedIn = await authService.isLoggedIn();
  
  if (!isLoggedIn) {
    print("❌ User not logged in");
    
    // Redirect to login page
    final loginResult = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => LoginPage(),
      ),
    );
    
    // If login was successful, proceed to add to cart
    if (loginResult == true) {
      _addToCart(product); // Retry adding to cart
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Login required to add items to cart')),
      );
    }
    return;
  }

  // 2. Get FRESH token and user ID from AuthService
  final token = await authService.getToken();
  final userId = await authService.getUserId();

  print('🔍 Debug - Token: ${token != null ? "Exists" : "Null"}');
  print('🔍 Debug - User ID: $userId');

  if (userId == null || token == null) {
    print("❌ User ID or Token not found");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Authentication failed')),
    );
    return;
  }

  print("✅ User authenticated - ID: $userId");

  // 3. Create the cart item
  final cartItem = CartItem(
    productId: product.id,
    productName: product.alias,
    price: product.price,
    imageUrl: product.image.isNotEmpty ? product.image : 'https://picsum.photos/200/200?random=${product.id}',
    quantity: _quantity,
    addedAt: DateTime.now(),
    syncedWithApi: false,
  );

  // 4. Call API with the FRESH token from AuthService
  try {
    await CartService.addToCart(
      token: token,
      cartItem: cartItem,
      userId: userId,
    );

    print("✅ Item added to cart successfully via API");

    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${product.alias} added to cart'),
        action: SnackBarAction(
          label: 'View Cart',
          onPressed: () {
            // Navigate to cart screen after successful addition
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => CartScreen()),
            );
          },
        ),
      ),
    );
  } catch (e) {
    print("❌ Failed to add to cart: $e");
    
    // If it's an authentication error, log out and prompt to login again
    if (e.toString().contains('401') || e.toString().contains('unauthorized')) {
      await authService.logout();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Session expired. Please login again.')),
      );
      
      // Redirect to login
      final loginResult = await Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => LoginPage()),
      );
      
      if (loginResult == true) {
        _addToCart(product); // Retry after login
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to add item to cart: $e')),
      );
    }
  }
}


  void _buyNow(Product product) {
    // TODO: Implement checkout flow
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Proceed to buy ${product.alias} ($_quantity pcs)')),
    );
  }

  Widget _buildImageCarousel(Product product) {
    // product.image might be single string; using dummy carousel if none
    final images = <String>[];
    if (product.image.isNotEmpty) images.add(product.image);
    // add dummy placeholders if none or to simulate multiple images
    if (images.isEmpty) {
      images.add('https://picsum.photos/800/600?random=${product.id}');
      images.add('https://picsum.photos/800/600?random=${product.id + 1}');
    }

    return Column(
      children: [
        SizedBox(
          height: 260,
          child: PageView.builder(
            itemCount: images.length,
            onPageChanged: (i) => setState(() => _carouselIndex = i),
            itemBuilder: (context, index) {
              final img = images[index];
              return Hero(
                tag: 'product-image-${product.id}',
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0),
                  child: Card(
                    elevation: 6,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                    clipBehavior: Clip.hardEdge,
                    child: Image.network(
                      img,
                      height: 260,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, progress) {
                        if (progress == null) return child;
                        return Container(
                          color: Colors.grey.shade200,
                          alignment: Alignment.center,
                          child: CircularProgressIndicator(
                            value: progress.expectedTotalBytes != null
                                ? progress.cumulativeBytesLoaded /
                                    progress.expectedTotalBytes!
                                : null,
                          ),
                        );
                      },
                      errorBuilder: (_, __, ___) => Container(
                        color: Colors.grey.shade200,
                        alignment: Alignment.center,
                        child: const Icon(Icons.broken_image, size: 64),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        _buildDots(images.length),
      ],
    );
  }

  Widget _buildDots(int count) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        count,
        (i) => AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: _carouselIndex == i ? 12 : 8,
          height: _carouselIndex == i ? 12 : 8,
          decoration: BoxDecoration(
            color: _carouselIndex == i ?  Color(0xFF2B2F73): Colors.grey,
            borderRadius: BorderRadius.circular(6),
          ),
        ),
      ),
    );
  }
Widget _buildRelatedProductsPlaceholder() {
  return SizedBox(
    height: 180,
    child: ListView.separated(
      scrollDirection: Axis.horizontal,
     
      itemBuilder: (context, index) => Container(
        width: 120,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  'https://picsum.photos/200/200?random=$index',
                  width: double.infinity,
                  height: double.infinity,
                  fit: BoxFit.cover, // ensures the image covers the container
                  errorBuilder: (_, __, ___) => Container(
                    color: Colors.grey.shade200,
                    alignment: Alignment.center,
                    child: const Icon(Icons.broken_image, size: 32),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            const Text('Related', style: TextStyle(fontSize: 12)),
            const SizedBox(height: 2),
            Text('Product ${index + 1}', style: const TextStyle(fontSize: 12)),
          ],
        ),
      ),
      separatorBuilder: (_, __) => const SizedBox(width: 12),
      itemCount: 6,
    ),
  );
}



  Future<void> _refresh() async {
    setState(() {
      _productDetailFuture = fetchProduct(widget.productId);
    });
    await _productDetailFuture;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        // improved AppBar
      appBar: AppBar(
        title: const Text('Product Details',style: TextStyle(color: Colors.white),),
        centerTitle: true,
         iconTheme: const IconThemeData(
            color: Colors.white, // ✅ back menu icon color white
          ),
        flexibleSpace: Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF2B2F73),
            Color(0xFF1A1C40),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
        ),
          elevation: 2,
        ),
        body: FutureBuilder<Product>(
          future: _productDetailFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              // simple loading state
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              // friendly error UI with retry
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.error_outline, size: 48, color: Colors.red.shade400),
                      const SizedBox(height: 12),
                      Text(
                        'Failed to load product.\n${snapshot.error}',
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton.icon(
                        onPressed: () => _refresh(),
                        icon: const Icon(Icons.refresh),
                        label: const Text('Retry'),
                      )
                    ],
                  ),
                ),
              );
            } else if (!snapshot.hasData) {
              return const Center(child: Text('No product details available'));
            } else {
              final product = snapshot.data!;
                final priceText = '₹${(product.price * _quantity).toStringAsFixed(2)}';

      
              return RefreshIndicator(
                onRefresh: _refresh,
                child: Stack(
                  children: [
                    SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
                      physics: const AlwaysScrollableScrollPhysics(),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildImageCarousel(product),
                          const SizedBox(height: 12),
      
                          // title + price + rating row
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Text(product.alias,
                                    style: const TextStyle(
                                        fontSize: 22, fontWeight: FontWeight.bold)),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(priceText,
                                      style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.green)),
                                  const SizedBox(height: 6),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: Colors.orange.shade50,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: const [
                                        Icon(Icons.star, size: 16, color: Colors.amber),
                                        SizedBox(width: 6),
                                        Text('4.5', style: TextStyle(fontSize: 13)),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
      
                          const SizedBox(height: 12),
      
                          // short description
                          if (product.sdescription.isNotEmpty)
                            Text(product.sdescription, style: const TextStyle(fontSize: 15)),
      
                          const SizedBox(height: 12),
      
                          // stock / tags place
                          Text('Availability: ${product.batch.isNotEmpty ? 'In stock' : 'Out of stock'}',
                              style: TextStyle(
                                  color: product.batch.isNotEmpty ? Colors.green : Colors.redAccent,
                                  fontWeight: FontWeight.w600)),
      
                          const SizedBox(height: 12),
      
                          // expandable full description
                          ExpansionTile(
                            tilePadding: EdgeInsets.zero,
                            title: const Text('Product Description'),
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 8),
                                child: Text(product.details.isNotEmpty ? product.details : product.description),
                              ),
                            ],
                          ),
      
                          const SizedBox(height: 12),
      
                          // batches list (if any)
                          if (product.batch.isNotEmpty) ...[
                            const Text('Batches', style: TextStyle(fontWeight: FontWeight.bold)),
                            const SizedBox(height: 8),
                            Column(
                              children: product.batch.map((b) {
                                return ListTile(
                                  dense: true,
                                  contentPadding: EdgeInsets.zero,
                                  title: Text(b.name),
                                  subtitle: Text('Expiry: ${b.expDate} • Price: ${b.price}'),
                                );
                              }).toList(),
                            ),
                            const SizedBox(height: 12),
                          ],
      
                          // cart items (if any) - small summary
                          if (product.cart.isNotEmpty) ...[
                            const Text('In Cart', style: TextStyle(fontWeight: FontWeight.bold)),
                            const SizedBox(height: 8),
                            Column(
                              children: product.cart.map((c) {
                                return ListTile(
                                  dense: true,
                                  contentPadding: EdgeInsets.zero,
                                  title: Text('${c.quantity} x ${product.alias}'),
                                  subtitle: Text('Amount: ${c.amount}'),
                                );
                              }).toList(),
                            ),
                            const SizedBox(height: 12),
                          ],
      
                          const SizedBox(height: 8),
                          const Text('Related Products', style: TextStyle(fontWeight: FontWeight.bold)),
                          const SizedBox(height: 8),
                          _buildRelatedProductsPlaceholder(),
      
                         
                        ],
                      ),
                    ),
      
                    // bottom bar
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, -2))],
                        ),
                        child: Row(
                          children: [
                           
                           
                           
      
                            // quantity
                          
Container(
  width: 120, 
  // optional: fixes height so it looks neat
  padding: const EdgeInsets.symmetric(horizontal: 4),
  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(10),
    border: Border.all(color: Colors.grey.shade300),
    color: Colors.white, // optional background fill
  ),
  child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween, // evenly space items
    children: [
      IconButton(
        icon: const Icon(Icons.remove),
        iconSize: 18,
        splashRadius: 18,
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints(),
        onPressed: _decreaseQuantity,
      ),
      Text(
        '$_quantity',
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
      ),
      IconButton(
        icon: const Icon(Icons.add),
        iconSize: 18,
        splashRadius: 18,
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints(),
        onPressed: _increaseQuantity,
      ),
    ],
  ),
),   const SizedBox(width: 12),
                            // Add to Cart button
  Expanded(
  child: Container(
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [ Color(0xFF2B2F73),
            Color(0xFF1A1C40),],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderRadius: BorderRadius.circular(10),
    ),
    child: ElevatedButton(
      onPressed: () => _addToCart(product),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.transparent, // important!
        shadowColor: Colors.transparent,     // optional: remove shadow
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      child: const Text(
        'Add to Cart',
        style: TextStyle(fontSize: 14,color: Colors.white),
      ),
    ),
  ),
),

      
                            const SizedBox(width: 8),
      
                            // Buy now
                          Expanded(
  child: Container(
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [Colors.amber.shade300, Colors.orange],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderRadius: BorderRadius.circular(10),
    ),
    child: ElevatedButton(
      onPressed: () => _buyNow(product),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.transparent, // make button background transparent
        shadowColor: Colors.transparent,     // remove default shadow
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      ),
      child: const Text(
        'Buy Now',
        style: TextStyle( color: Color(0xFF2B2F73)),
      ),
    ),
  ),
),

                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }
          },
        ),
      ),
    );
  }
}
