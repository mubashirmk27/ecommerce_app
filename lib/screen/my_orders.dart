import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/about/models/my_order.dart';
import 'package:flutter_ecommerce_app/secrets.dart';
import 'package:flutter_ecommerce_app/sevices/my_order_service.dart';

class MyOrdersScreen extends StatefulWidget {
 

  const MyOrdersScreen({super.key, });

  @override
  State<MyOrdersScreen> createState() => _MyOrdersScreenState();
}

class _MyOrdersScreenState extends State<MyOrdersScreen> {
  late Future<List<MyOrder>> ordersFuture;
  final MyOrderService _orderService = MyOrderService();

  @override
  void initState() {
    super.initState();
    ordersFuture = _orderService.fetchAllOrders();
  }
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
         backgroundColor: Color(0xFF2B2F73),
        title: const Text("My Orders", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        leading:  IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        
      ),
      body: FutureBuilder<List<MyOrder>>(
        future: ordersFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No Orders Found"));
          }

          final orders = snapshot.data!;

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: orders.length,
            itemBuilder: (context, index) {
              final order = orders[index];
      final totalAmount = order.details.fold<double>(
  0.0,
  (sum, item) => sum + (item.total ?? 0.0),
);
              return Container(
                margin: const EdgeInsets.only(bottom: 14),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                 
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6,
                      offset: Offset(0, 3),
                    )
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Order Number + Date
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Order #${order.orderId}",
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          "${order.orderDate.toLocal().toString().substring(0, 10)}",
                          style: const TextStyle(
                            fontSize: 13,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    // Items List
                    Column(
                      children: order.details.map((item) {
                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Product Image
                              Container(
                                width: 80,
                                height: 80,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: Colors.grey.shade200,
                                  image: DecorationImage(
                                    image: NetworkImage(  "$image_URL${item.product.icon}",),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),

                              // Product Info
                            Expanded(
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // Product Name
      Text(
        item.product.description,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),

      const SizedBox(height: 6),

      // Price
      Text(
        "₹${item.price}",
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.bold,
          color: Colors.green,
        ),
      ),

      const SizedBox(height: 4),

      // Qty
      Text(
        "Quantity: ${item.quantity}",
        style: const TextStyle(
          fontSize: 13,
          color: Colors.grey,
        ),
      ),

      const SizedBox(height: 6),

      // Batch Name
      Text(
        "Batch: ${batchNameValues.reverse[item.batch.name]}",
        style: const TextStyle(
          fontSize: 13,
          color: Colors.black87,
        ),
      ),

      // Serial Number
      Text(
        "Serial: ${serialNoValues.reverse[item.batch.serialNo]}",
        style: const TextStyle(
          fontSize: 13,
          color: Colors.black54,
        ),
      ),

      // Expiry Date
      Text(
        "Expiry: ${item.batch.expDate.toLocal().toString().substring(0, 10)}",
        style: const TextStyle(
          fontSize: 13,
          color: Colors.redAccent,
        ),
      ),
    ],
  ),
),

                            ],
                          ),
                        );
                      }).toList(),
                    ),

                    const Divider(),

                    // Total Section
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Total Amount",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          "₹${totalAmount.toStringAsFixed(2)}",
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: Color(0xff2B2F73),
                          ),
                        ),
                      ],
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
