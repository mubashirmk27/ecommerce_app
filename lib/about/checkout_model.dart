

import 'package:flutter_ecommerce_app/about/models/my_order.dart';

class CheckoutRequest {
  DateTime date;
  NewAddress?newAddress;
  String description;
  String discount;
  String amount;
    String status;
  List<Detail> details;


  CheckoutRequest({
    required this.date,
    this.newAddress,
    required this.description,
    required this.discount,
    required this.amount,
       required this.status,
    required this.details,
  });

   factory CheckoutRequest.fromJson(Map<String, dynamic> json) {
    return CheckoutRequest(
      date: DateTime.parse(json['date']),
      newAddress: json['new_address'] != null
          ? NewAddress.fromJson(json['new_address'])
          : null,
      description: json['description'],
      discount: json['discount'],
      amount: json['amount'],
        status: json['status'] ?? 'Pending',
      details:
          List<Detail>.from(json['details'].map((x) => Detail.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
        'date': date.toIso8601String(),
        if (newAddress != null) 'new_address': newAddress!.toJson(),
        'description': description,
        'discount': discount,
        'amount': amount,
           'status': status,
        'details': List<dynamic>.from(details.map((x) => x.toJson())),
      };
}
class Detail {
  int product;
 final int? unit; 
  int quantity;
  String price;
  String total;

  Detail({
    required this.product,
     this.unit,
    required this.quantity,
    required this.price,
    required this.total,
  });

  factory Detail.fromJson(Map<String, dynamic> json) => Detail(
        product: json['product']['id'],   // extract id from product object
       // parse batch object
        unit: json['unit'] is int ? json['unit'] : json['unit']?['id'],     // parse unit object
        quantity: json['quantity'],
        price: json['price'],
        total: json['total'],
      );

  Map<String, dynamic> toJson() => {
        'product': product,    
        'unit': unit,
        'quantity': quantity,
        'price': price,
        'total': total,
      };
}

class NewAddress {
  String address;
  int contact;
  String type;

  NewAddress({
    required this.address,
    required this.contact,
    required this.type,
  });

  factory NewAddress.fromJson(Map<String, dynamic> json) => NewAddress(
        address: json['address'],
        contact: json['contact'],
        type: json['type'],
      );

  Map<String, dynamic> toJson() => {
        'address': address,
        'contact': contact,
        'type': type,
      };
}

  // product: _parseProductId(json['product']), //  Fixed
  //       unit: json['unit'] != null ? Unit.fromJson(json['unit']) : null