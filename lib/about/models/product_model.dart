import 'package:flutter_ecommerce_app/secrets.dart';

class Product {
  final int id;
  final String alias;
  final String description;
  final String sdescription;
  final String details;
  final double price;
    String icon;
  final List<Batch> batch;
  final List<Cart> cart;
  final List<Combo> combo;
  final List<Wishlist> wishlist;
  final List<Product> relatedProducts;
  

  Product({
    required this.id,
    required this.alias,
    required this.description,
    required this.sdescription,
    required this.details,
    required this.price,
    required this.icon,
    required this.batch,
    required this.cart,
    required this.combo,
    required this.wishlist,
    required this.relatedProducts,
    
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      alias: json['alias'] ?? '',
      description: json['description'] ?? '',
      sdescription: json['sdescription'] ?? '',
      details: json['details'] ?? '',
      price: (json['price'] is int)
          ? (json['price'] as int).toDouble()
          : double.tryParse(json['price'].toString()) ?? 0.0,
 icon: (json['icon'] != null)
    ? '$image_URL${json['icon']}'  // prepend base URL if needed
    : '',

      batch: (json['batch'] as List<dynamic>?)
              ?.map((b) => Batch.fromJson(b))
              .toList() ??
          [],
      cart: (json['cart'] as List<dynamic>?)
              ?.map((c) => Cart.fromJson(c))
              .toList() ??
          [],
      combo: (json['combo'] as List<dynamic>?)
              ?.map((co) => Combo.fromJson(co))
              .toList() ??
          [],
      wishlist: (json['wishlist'] as List<dynamic>?)
              ?.map((w) => Wishlist.fromJson(w))
              .toList() ??
          [],
            relatedProducts: (json['related'] as List<dynamic>?)
              ?.map((e) => Product.fromJson(e))
              .toList() ?? [],
    );
  }
}

class Batch {
  final int id;
  final String name;
  final String manDate;
  final String serialNo;
  final String barCode;
  final String expDate;
  final String price;
  final String desc;
  final bool isActive;
  final NestedProduct? product;

  Batch({
    required this.id,
    required this.name,
    required this.manDate,
    required this.serialNo,
    required this.barCode,
    required this.expDate,
    required this.price,
    required this.desc,
    required this.isActive,
    this.product,
  });

  factory Batch.fromJson(Map<String, dynamic> json) {
    return Batch(
      id: json['id'],
      name: json['name'] ?? '',
      manDate: json['man_date'] ?? '',
      serialNo: json['serial_no'] ?? '',
      barCode: json['bar_code'] ?? '',
      expDate: json['exp_date'] ?? '',
      price: json['price']?.toString() ?? '0',
      desc: json['desc'] ?? '',
      isActive: json['is_active'] ?? false,
      product: json['product'] != null
          ? NestedProduct.fromJson(json['product'])
          : null,
    );
  }
}

class Cart {
  final int id;
  int quantity;       // mutable
  double price;       // number
  double amount;      // number
  final NestedProduct? product;
  final CartUser? user;
  final Unit? unit;
  final Batch? batch;

  Cart({
    required this.id,
    required this.quantity,
    required this.price,
    required this.amount,
    this.product,
    this.user,
    this.unit,
    this.batch,
  });

  factory Cart.fromJson(Map<String, dynamic> json) {
    return Cart(
      id: json['id'],
      quantity: json['quantity'] ?? 0,
      price: double.tryParse(json['price']?.toString() ?? '0') ?? 0.0,
      amount: double.tryParse(json['amount']?.toString() ?? '0') ?? 0.0,
      product: json['product'] != null
          ? NestedProduct.fromJson(json['product'])
          : null,
      user: json['user'] != null ? CartUser.fromJson(json['user']) : null,
      unit: json['unit'] != null ? Unit.fromJson(json['unit']) : null,
       batch: json['batch'] != null ? Batch.fromJson(json['batch']) : null,
);
}
}

class Combo {
  final int id;
  final int quantity;
  final NestedCombo? combo;
  final NestedProduct? product;
  final Batch? batch;
  final Unit? unit;

  Combo({
    required this.id,
    required this.quantity,
    this.combo,
    this.product,
    this.batch,
    this.unit,
  });

  factory Combo.fromJson(Map<String, dynamic> json) {
    return Combo(
      id: json['id'],
      quantity: json['quantity'] ?? 0,
      combo: json['combo'] != null ? NestedCombo.fromJson(json['combo']) : null,
      product:
          json['product'] != null ? NestedProduct.fromJson(json['product']) : null,
      batch: json['batch'] != null ? Batch.fromJson(json['batch']) : null,
      unit: json['unit'] != null ? Unit.fromJson(json['unit']) : null,
    );
  }
}

class Wishlist {
  final int id;
  final NestedProduct? product;
  final CartUser? user;
  final Batch? batch;

  Wishlist({
    required this.id,
    this.product,
    this.user,
    this.batch,
  });

  factory Wishlist.fromJson(Map<String, dynamic> json) {
    return Wishlist(
      id: json['id'],
      product: json['product'] != null
          ? NestedProduct.fromJson(json['product'])
          : null,
      user: json['user'] != null ? CartUser.fromJson(json['user']) : null,
      batch: json['batch'] != null ? Batch.fromJson(json['batch']) : null,
    );
  }
}

class NestedProduct {
  final int id;
  final String alias;
  final String icon;

  NestedProduct({
    required this.id,
    required this.alias,
    required this.icon,
  });

 factory NestedProduct.fromJson(Map<String, dynamic> json) {
 final imageUrl = (json['icon'] != null && json['icon'].toString().isNotEmpty)
        ? (json['icon'].toString().startsWith('http')
            ? json['icon'] // already a full URL
            : '$image_URL${json['icon']}') // relative path → add base URL
        : 'https://via.placeholder.com/150'; // fallback placeholder
    return NestedProduct(
      id: json['id'] ?? 0,
      alias: json['alias'] ?? '',
      icon: imageUrl, // ✅ use variable
    );
  }
}



class NestedCombo {
  final int id;
  final String name;
  final String expDate;

  NestedCombo({
    required this.id,
    required this.name,
    required this.expDate,
  });

  factory NestedCombo.fromJson(Map<String, dynamic> json) {
    return NestedCombo(
      id: json['id'],
      name: json['name'] ?? '',
      expDate: json['exp_date'] ?? '',
    );
  }
}

class CartUser {
  final int id;
  final String username;
  final String email;
  final List<UserRole> roles;

  CartUser({
    required this.id,
    required this.username,
    required this.email,
    required this.roles,
  });

  factory CartUser.fromJson(Map<String, dynamic> json) {
    return CartUser(
      id: json['id'],
      username: json['username'] ?? '',
      email: json['email'] ?? '',
      roles: (json['roles'] as List<dynamic>?)
              ?.map((r) => UserRole.fromJson(r))
              .toList() ??
          [],
    );
  }
}

class UserRole {
  final int id;
  final String name;

  UserRole({
    required this.id,
    required this.name,
  });

  factory UserRole.fromJson(Map<String, dynamic> json) {
    return UserRole(
      id: json['id'],
      name: json['name'] ?? '',
    );
  }
}

class Unit {
  final int id;
  final String name;

  Unit({
    required this.id,
    required this.name,
  });

  factory Unit.fromJson(Map<String, dynamic> json) {
    return Unit(
      id: json['id'],
      name: json['name'] ?? '',
    );
  }
}
