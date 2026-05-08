import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/about/models/categorymodelapi.dart';
import 'package:flutter_ecommerce_app/sevices/auth_service.dart';
import 'package:flutter_ecommerce_app/sevices/categoryapi.dart';

class CategoryProductScreen extends StatefulWidget {
  final String categoryName;
  final int categoryId;
  
  const CategoryProductScreen({
    super.key, 
    required this.categoryName,
    required this.categoryId,
  });

  @override
  State<CategoryProductScreen> createState() => _CategoryProductScreenState();
}

class _CategoryProductScreenState extends State<CategoryProductScreen> {
  Future<List<CategoryModel>>? _futureProducts;

  @override
  void initState() {
    super.initState();
    _initTokenAndFetch();
  }

  Future<void> _initTokenAndFetch() async {
    print('🚀 Initializing product fetch...');
    print('📋 Category Name: ${widget.categoryName}');
    print('🆔 Category ID: ${widget.categoryId}');
    
    final token = await AuthService().getToken();
    if (token != null) {
      print('🔑 Token found, setting up services...');
      EcommerceServices.setToken(token);
      
      setState(() {
        // IMPORTANT: Use getProductsByGroupId instead of getProductsByCategoryId
        _futureProducts = EcommerceServices.getProductsByGroupId(widget.categoryId);
      });
    } else {
      print(' No token found');
    }
  }

  // Image URL helper - FIXED
  String _getFullImageUrl(String? icon) {
    if (icon == null || icon.isEmpty) {
      return '';
    }
    
    try {
      String imagePath = icon;
      
      // Remove file:// protocol
      if (imagePath.startsWith('file://')) {
        imagePath = imagePath.replaceFirst('file://', '');
      }
      
      // Ensure it starts with /
      if (!imagePath.startsWith('/')) {
        imagePath = '/$imagePath';
      }
      
      // Create full URL - USE MEDIA DOMAIN for product images
      // Based on your logs, images are on media.exouzia.com
      if (imagePath.contains('/media/')) {
        return 'https://media.exouzia.com$imagePath';
      } else {
        return 'https://erpbackend.exouzia.com$imagePath';
      }
    } catch (e) {
      print('Error fixing image URL: $e');
      return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.categoryName),
        backgroundColor: Color(0xFF2B2F73),
        foregroundColor: Colors.white,
      ),
      body: FutureBuilder<List<CategoryModel>>(
        future: _futureProducts,
        builder: (context, snapshot) {
          // Show loading state
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF2B2F73)),
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Loading ${widget.categoryName}...',
                    style: TextStyle(
                      color: Color(0xFF2B2F73),
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            );
          }
          
          // Show error state
          if (snapshot.hasError) {
            print(' Error in FutureBuilder: ${snapshot.error}');
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, size: 50, color: Colors.red),
                  SizedBox(height: 16),
                  Text(
                    'Error loading products',
                    style: TextStyle(color: Colors.red, fontSize: 16),
                  ),
                  SizedBox(height: 8),
                  Text(
                    '${snapshot.error}',
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _initTokenAndFetch,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF2B2F73),
                    ),
                    child: Text('Try Again', style: TextStyle(color: Colors.white)),
                  ),
                ],
              ),
            );
          }
          
          // Show empty state
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            print('️ No products data available');
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.search_off, size: 50, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    'No products found in ${widget.categoryName}',
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Try again later or check back soon',
                    style: TextStyle(color: Colors.grey[600], fontSize: 12),
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _initTokenAndFetch,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF2B2F73),
                    ),
                    child: Text('Refresh', style: TextStyle(color: Colors.white)),
                  ),
                ],
              ),
            );
          }
           
          // Show products
          final products = snapshot.data!;
          print('Loaded ${products.length} products for ${widget.categoryName}');
          
          return Column(
            children: [
              // Show product count
              Padding(
                padding: EdgeInsets.all(8),
                child: Text(
                  '${products.length} products found',
                  style: TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              
              // Products grid
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(12),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 0.7,
                  ),
                  itemCount: products.length,
                  itemBuilder: (context, index) {
                    final product = products[index];
                    final imageUrl = _getFullImageUrl(product.icon);
                    
                    print('🛒 Product ${index + 1}: ${product.name}');
                    print('   Image URL: $imageUrl');
                    
                    return Card(
                      elevation: 4,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // Image section
                          Expanded(
                            child: imageUrl.isNotEmpty
                                ? ClipRRect(
                                    borderRadius: BorderRadius.vertical(
                                      top: Radius.circular(12),
                                    ),
                                    child: Image.network(
                                      imageUrl,
                                      fit: BoxFit.cover,
                                      errorBuilder: (context, error, stackTrace) {
                                        print(' Image load error: $error');
                                        return Container(
                                          color: Colors.grey[200],
                                          child: Center(
                                            child: Column(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                Icon(
                                                  Icons.broken_image,
                                                  size: 40,
                                                  color: Colors.grey,
                                                ),
                                                SizedBox(height: 4),
                                                Text(
                                                  'Image Error',
                                                  style: TextStyle(fontSize: 10),
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                      loadingBuilder: (context, child, loadingProgress) {
                                        if (loadingProgress == null) return child;
                                        return Center(
                                          child: CircularProgressIndicator(
                                            value: loadingProgress.expectedTotalBytes != null
                                                ? loadingProgress.cumulativeBytesLoaded / 
                                                  loadingProgress.expectedTotalBytes!
                                                : null,
                                            color: Color(0xFF2B2F73),
                                          ),
                                        );
                                      },
                                    ),
                                  )
                                : Container(
                                    color: Colors.grey[200],
                                    child: Center(
                                      child: Icon(
                                        Icons.image_not_supported,
                                        size: 40,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ),
                          ),
                          
                          // Product details
                          Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  product.name ?? 'No Name',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                    color: Colors.black87,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                SizedBox(height: 4),
                                if (product.sname != null && product.sname!.isNotEmpty)
                                  Text(
                                    product.sname!,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey[600],
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                SizedBox(height: 6),
                                // Show price if available, otherwise show alias
                                if (product.price != null && product.price! > 0)
                                  Text(
                                    '₹${product.price!.toStringAsFixed(2)}',
                                    style: TextStyle(
                                      color: Colors.green,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                    ),
                                  )
                                else if (product.alias != null && product.alias!.isNotEmpty)
                                  Text(
                                    product.alias!,
                                    style: TextStyle(
                                      color: Colors.green,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}