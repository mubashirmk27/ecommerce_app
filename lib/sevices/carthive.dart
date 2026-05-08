import 'package:flutter_ecommerce_app/about/models/my_order.dart';
import 'package:hive/hive.dart';


@HiveType(typeId: 0)
class CartItem {
  @HiveField(0)
  final int productId;
  
  @HiveField(1)
  final String productName;
  
  @HiveField(2)
  final double price;
  
  @HiveField(3)
  final String imageUrl;
  
  @HiveField(4)
  int quantity;
  
  @HiveField(5)
  final DateTime addedAt;
  
  @HiveField(6)
  bool syncedWithApi;

   
  @HiveField(7) // new field
  int? key; 
  
  @HiveField(8) // NEW FIELD: Store the cart ID from API
  int? cartId;

  @HiveField(9)
 double amount;

//  @HiveField(10)
//  bool?  isBatch;

 
//  @HiveField(11)
// Unit?  baseUom;


  CartItem({
    required this.productId,
    required this.productName,
    required this.price,
    required this.imageUrl,
    required this.quantity,
    required this.addedAt,
    this.syncedWithApi = false,
    this.cartId,
    //  this.isBatch,
    //  this.baseUom,
    
  }): amount = price * quantity; 

  double get totalPrice => price * quantity;

  Map<String, dynamic> toApiMap() {
    return {
     
      'product': productId,
      'quantity': quantity,
      'price': price,
      'amount': (price * quantity).toStringAsFixed(2),
    };
  }
}

