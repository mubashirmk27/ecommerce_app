import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/services/ecommerce_services.dart';
import 'package:flutter_ecommerce_app/services/service_models.dart';

class CategoryProductScreen extends StatefulWidget {
  final String categoryName;
  const CategoryProductScreen({super.key, required this.categoryName});

  @override
  State<CategoryProductScreen> createState() => _CategoryProductScreenState();
}

class _CategoryProductScreenState extends State<CategoryProductScreen> {
  late Future<List<ServiceModels>> _futureProducts;

  @override
  void initState() {
    super.initState();
    _futureProducts = _getProductsForCategory(widget.categoryName);
  }

  Future<List<ServiceModels>> _getProductsForCategory(String category) {
  // Remove spaces and make lowercase to handle "Kidswear", "Kids wear", etc.
  final key = category.replaceAll(' ', '').toLowerCase();

  switch (key) {
    case 'books':
      return EcommerceServices.fetchBooks();
    case 'handcraft':
      return EcommerceServices.fetchHandcraft();
    case 'kidswear':             // matches both "Kidswear" and "Kids wear"
      return EcommerceServices.fetchKidswear();
    case 'accessories':
      return EcommerceServices.fetchAccessories();
    case 'foodproducts':
      return EcommerceServices.fetchFoodProducts();
    case 'beautyandgrooming':
      return EcommerceServices.fetchBeuty();
    case 'supplements':
      return EcommerceServices.fetchsuppliments();
    default:
      return Future.value([]);
  }
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.categoryName),
        centerTitle: true,
      ),
      body: FutureBuilder<List<ServiceModels>>(
        future: _futureProducts,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No products found.'));
          }

          final products = snapshot.data!;
          return GridView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 0.75,
            ),
            itemCount: products.length,
            itemBuilder: (context, index) {
              final product = products[index];
              return Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: product.thumbnail != null
                            ? Image.network(
                                product.thumbnail!,
                                height: 100,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              )
                            : const Icon(Icons.image, size: 100),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        product.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        product.price != null
                            ? 'Price: ${product.price} ${product.currency ?? ""}'
                            : 'Not for sale',
                        style: TextStyle(
                          fontSize: 13,
                          color: product.price != null
                              ? Colors.green[700]
                              : Colors.grey[600],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
