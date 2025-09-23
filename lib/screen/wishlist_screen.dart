import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/about/models/product_model.dart';
import 'package:flutter_ecommerce_app/screen/build_homemenuwidget.dart';
import 'package:flutter_ecommerce_app/screen/productunit%20detailscreen.dart';
import 'package:flutter_ecommerce_app/secrets.dart';
import 'package:flutter_ecommerce_app/sevices/whishlistservice.dart';
import 'package:flutter_ecommerce_app/sevices/whislist%20provider.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class WishlistScreen extends StatefulWidget {
  const WishlistScreen({super.key});

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  final WishlistService _wishlistService = WishlistService();
  List<Wishlist> _wishlistItems = [];
  Map<int, double> _productPrices = {}; // Store product prices by product ID
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadWishlist();
  }

  Future<void> _loadWishlist() async {
    try {
      final wishlistProvider = Provider.of<WishlistProvider>(context, listen: false);
      final token = wishlistProvider.token;
      
      final items = await _wishlistService.getWishlist(token);
      
      // Fetch prices for all products in the wishlist
      for (final item in items) {
        if (item.product != null) {
          final price = await _fetchProductPrice(token, item.product!.id);
          _productPrices[item.product!.id] = price;
        }
      }
      
      setState(() {
        _wishlistItems = items;
        _isLoading = false;
      });
    } catch (e) {
      print('Error loading wishlist: $e');
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<double> _fetchProductPrice(String token, int productId) async {
    try {
      final uri = Uri.parse('$BASE_URL/Home/products/$productId');
      final response = await http.get(uri, headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      });

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data is Map<String, dynamic> && data.containsKey('price')) {
          return (data['price'] is int)
              ? (data['price'] as int).toDouble()
              : double.tryParse(data['price'].toString()) ?? 0.0;
        }
      }
      return 0.0;
    } catch (e) {
      print('Error fetching product price: $e');
      return 0.0;
    }
  }

 Future<void> _removeFromWishlist(int wishlistItemId, int productId) async {
  try {
    final wishlistProvider = Provider.of<WishlistProvider>(context, listen: false);
    
    // 🔹 Use provider function to remove and update state
    await wishlistProvider.removeProduct(productId);

    setState(() {
      _wishlistItems.removeWhere((item) => item.id == wishlistItemId);
      _productPrices.remove(productId);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Removed from wishlist')),
    );
  } catch (e) {
    print('Error removing from wishlist: $e');
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Failed to remove item')),
    );
  }
}


  void _showClearWishlistDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Clear Wishlist'),
        content: Text('Are you sure you want to clear your entire wishlist?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              await _clearAllWishlistItems();
            },
            child: Text('Clear', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

 Future<void> _clearAllWishlistItems() async {
  try {
    final wishlistProvider = Provider.of<WishlistProvider>(context, listen: false);
    final token = wishlistProvider.token;

    // 🔹 Remove all items from server
    for (final item in List.from(_wishlistItems)) {
      await _wishlistService.removeFromWishlist(token, item.id);
    }

    // 🔹 Clear local state
    setState(() {
      _wishlistItems.clear();
      _productPrices.clear();
    });

    // 🔹 Clear provider state
    wishlistProvider.clearWishlist(); // ✅ New function in WishlistProvider

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Wishlist cleared')),
    );
  } catch (e) {
    print('Error clearing wishlist: $e');
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Failed to clear wishlist')),
    );
  }
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(onTap: (){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>BuildHomeMenu()));
        },
          child: Icon(Icons.arrow_back,color: Colors.white,)),
        title: Text('My Wishlist',style: TextStyle(color: Colors.white),
        ),centerTitle: true,
        backgroundColor: Color(0xFF2B2F73),
        actions: [
          if (_wishlistItems.isNotEmpty && !_isLoading)
            IconButton(
              icon: Icon(Icons.clear_all_rounded,color: Colors.white,),
              onPressed: _showClearWishlistDialog,
            ),
        ],
      ),
      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : _wishlistItems.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.favorite_border, size: 64, color: Colors.grey),
                      SizedBox(height: 16),
                      Text(
                        'Your wishlist is empty',
                        style: TextStyle(fontSize: 18, color: Colors.grey),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Add items you love to your wishlist',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                )
              : RefreshIndicator(
                  onRefresh: _loadWishlist,
                  child: ListView.builder(
                    padding: EdgeInsets.all(16),
                    itemCount: _wishlistItems.length,
                    itemBuilder: (context, index) {
                      
                      final item = _wishlistItems[index];
                      final nestedProduct = item.product;
                      
                      if (nestedProduct == null) return SizedBox();

                      // Get the actual price from our stored prices
                      final double price = _productPrices[nestedProduct.id] ?? 0.0;
                      final double oldPrice = price * 1.2;
                      final imageUrl = nestedProduct.image.isNotEmpty
                         ? nestedProduct.image
                     : "https://picsum.photos/200/200?random=$index";
                     
                        print("🖼 Wishlist Image URL: $imageUrl");
                    
                     return GestureDetector(
                       onTap: () {
    // Navigate to ProductScreen
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductScreen(productId: nestedProduct.id),
      ),
    );
  },
                       child: Card(
                         margin: EdgeInsets.only(bottom: 12),
                         child: Padding(
                           padding: EdgeInsets.all(8),
                           child: Row(
                             children: [
                               // Image
                               Container(
                                 width: 100, // Adjust as needed
                                 height: 100,
                                 decoration: BoxDecoration(
                                   borderRadius: BorderRadius.circular(8),
                                   image: DecorationImage(
                                     image: NetworkImage(imageUrl),
                                     fit: BoxFit.cover,
                                   ),
                                 ),
                               ),
                               SizedBox(width: 12),
                               // Product info
                               Expanded(
                                 child: Column(
                                   crossAxisAlignment: CrossAxisAlignment.start,
                                   children: [
                                     Text(
                                       nestedProduct.alias,
                                       style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                       maxLines: 1,
                                       overflow: TextOverflow.ellipsis,
                                     ),
                                     SizedBox(height: 6),
                                     Row(
                                       children: [
                                         Text(
                                           "₹${price.toStringAsFixed(2)}",
                                           style: TextStyle(
                        fontSize: 14,
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                                           ),
                                         ),
                                         SizedBox(width: 8),
                                         Text(
                                           "₹${oldPrice.toStringAsFixed(2)}",
                                           style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                        decoration: TextDecoration.lineThrough,
                                           ),
                                         ),
                                       ],
                                     ),
                                     SizedBox(height: 6),
                                     Text('Tap to view details', style: TextStyle(fontSize: 12)),
                                   ],
                                 ),
                               ),
                               IconButton(
                                 icon: Icon(Icons.delete, color: Colors.grey),
                                 onPressed: () => _removeFromWishlist(item.id, nestedProduct.id),
                               ),
                             ],
                           ),
                         ),
                       ),
                     );

                    },
                  ),
                ),
    );
  }
}