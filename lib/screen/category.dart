import 'package:flutter/material.dart';

import 'package:flutter_ecommerce_app/about/models/categorymodelapi.dart';
import 'package:flutter_ecommerce_app/secrets.dart';
import 'package:flutter_ecommerce_app/sevices/categoryapi.dart';
import 'package:flutter_ecommerce_app/token.dart';

class CategoryProductScreen extends StatefulWidget {
  final String categoryName;
  const CategoryProductScreen({super.key, required this.categoryName});

  @override
  State<CategoryProductScreen> createState() => _CategoryProductScreenState();
}

class _CategoryProductScreenState extends State<CategoryProductScreen> {
  late Future<List<CategoryModel>> _futureProducts;

  @override
  void initState() {
    super.initState();
    EcommerceServices.setToken(tkn);
  
    _futureProducts = _getProductsForCategory(widget.categoryName);
  }

Future<List<CategoryModel>> _getProductsForCategory(String category) {
  final key = category.replaceAll(' ', '').toLowerCase();
  switch (key) {
    case 'books':
      return EcommerceServices.fetchBooks();
    case 'handcraft':
      return EcommerceServices.fetchHandcraft();
    case 'kidswear':
      return EcommerceServices.fetchKidswear();
    case 'kidsaccessories': // ✅ Add this
      return EcommerceServices.fetchKidsAccessories();
    case 'accessories':
      return EcommerceServices.fetchAccessories();
    case 'foodproducts':
      return EcommerceServices.fetchFoodProducts();
    case 'beautyandgrooming':
      return EcommerceServices.fetchBeuty();
    case 'supplements':
      return EcommerceServices.fetchSuppliments();
    default:
      print('Unknown category: $category');
      return Future.value([]);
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
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF2B2F73)),
              ),
            );
          } else if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, size: 50, color: Colors.red),
                  SizedBox(height: 16),
                  Text(
                    'Error: ${snapshot.error}',
                    style: TextStyle(color: Colors.red),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            );
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.search_off, size: 50, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    'No products found in ${widget.categoryName}',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            );
          }
           
          final products = snapshot.data!;
          return GridView.builder(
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
            final fullImageUrl = product.fullImageUrl;

print('🖼️ Product Name: ${product.name}');

print('🔹 Full Image URL: $fullImageUrl');
print('--------------------------------');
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
                      child: product.icon != null
                          ? ClipRRect(
                              borderRadius: BorderRadius.vertical(
                                top: Radius.circular(12),
                              ),
                              child: Image.network(
                              fullImageUrl,

                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    color: Colors.grey[200],
                                    child: Center(
                                      child: Icon(
                                        Icons.broken_image,
                                        size: 40,
                                        color: Colors.grey,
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
                            product.name,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                              color: Colors.black87,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 4),
                          Text(
                            product.sname,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 6),
                         Text(
               product.sname ?? "No subtitle",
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
          );
        },
      ),
    );
  }
}