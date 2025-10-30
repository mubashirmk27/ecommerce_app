import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/about/models/product_model.dart';
import 'package:flutter_ecommerce_app/screen/build_homemenuwidget.dart';
import 'package:flutter_ecommerce_app/secrets.dart';
import 'package:flutter_ecommerce_app/sevices/productunit_api.dart';
import 'package:flutter_ecommerce_app/token.dart'; // contains BASE_URL & maybe token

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
    // ✅ Replace with your actual token
    const token = tkn;
    _productFutures = ProductUnitServices.fetchProductUnit(token);
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(onTap: (){
          Navigator.push(context,MaterialPageRoute(builder: (context)=>BuildHomeMenu()));
        },
          child: Icon(Icons.arrow_back,color: Colors.white,)),
        title: const Text("All Products",style: TextStyle(color: Colors.white),),
        backgroundColor:  Color(0xFF2B2F73),
        centerTitle: true,
      ),
      body: FutureBuilder<List<Product>>(
        future: _productFutures,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("❌ Error: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No products available"));
          }

          final products = snapshot.data!;

          return ListView.builder(
            padding: const EdgeInsets.all(10),
            itemCount: products.length,
            itemBuilder: (context, index) {
              final product = products[index];
              return Card(
                elevation: 3,
                margin: const EdgeInsets.symmetric(vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Container(
                  width: screenWidth * 0.95,
                  height: screenHeight * 0.18,
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    children: [
                      // ✅ Product image
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.network(
                          product.icon ?? 'https://via.placeholder.com/150',
                          width: screenWidth * 0.25,
                          height: screenHeight * 0.15,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              const Icon(Icons.image_not_supported, size: 40),
                        ),
                      ),
                      const SizedBox(width: 15),

                      // ✅ Product details
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              product.alias ?? "No Name",
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              product.description ?? "No description",
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: Colors.grey.shade600,
                                fontSize: 13,
                              ),
                            ),
                            const SizedBox(height: 8),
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
                ),
              );
            },
          );
        },
      ),
    );
  }
}
