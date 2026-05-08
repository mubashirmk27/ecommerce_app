import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/about/models/product_model.dart';
import 'package:flutter_ecommerce_app/screen/build_homemenuwidget.dart';
import 'package:flutter_ecommerce_app/sevices/productunit_api.dart';

class ProductViewAll extends StatefulWidget {
  const ProductViewAll({super.key});

  @override
  State<ProductViewAll> createState() => _ProductViewAllState();
}

class _ProductViewAllState extends State<ProductViewAll> {
  late Future<List<Product>> _productFutures;

  @override
  void initState() {
    super.initState();
    _productFutures = ProductUnitServices().fetchProductUnit();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => BuildHomeMenu()),
            );
          },
          child: const Icon(Icons.arrow_back, color: Colors.white),
        ),
        title: const Text(
          "All Products",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF2B2F73),
        centerTitle: true,
      ),
      body: FutureBuilder<List<Product>>(
        future: _productFutures,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text(" Error: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No products available"));
          }

          final products = snapshot.data!;

          return GridView.builder(
            padding: const EdgeInsets.all(10),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: screenWidth < 600 ? 2 : 3,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.68, // slightly taller for content
            ),
            itemCount: products.length,
            itemBuilder: (context, index) {
              final product = products[index];

              return Card(
  elevation: 3,
  shape: RoundedRectangleBorder(
    // borderRadius: BorderRadius.circular(15),
  ),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // Product image
      ClipRRect(
        borderRadius: const BorderRadius.only(
          // topLeft: Radius.circular(15),
          // topRight: Radius.circular(15),
        ),
        child: Image.network(
          product.icon ?? 'https://via.placeholder.com/150',
          width: double.infinity,
          height: 120, // fixed height for the image
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) =>
              const Icon(Icons.image_not_supported, size: 40),
        ),
      ),
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              product.alias ?? "No Name",
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              product.description ?? "No description",
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              "₹${product.price ?? 0}",
              style: const TextStyle(
                color: Colors.green,
                fontWeight: FontWeight.bold,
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
