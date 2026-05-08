// import 'package:flutter_ecommerce_app/secrets.dart';

// class CategoryModel {
//   final int id;
//   final String? name;
//   final String? sname;
//   final double? price;
//   final String? alias;
//   final String? slug;
//   final int? groupUnder;
//   final String? icon; // <-- just a string path

//   CategoryModel({
//     required this.id,
//    this.name,
//     this.sname,
//     this.price,
//     this.alias,
//     this.slug,
//     this.groupUnder,
//     this.icon,
//   });

//   factory CategoryModel.fromJson(Map<String, dynamic> json) {
//     return CategoryModel(
//       id: json['id'] as int,
     
//       name: json['name']?.toString(),
//       sname: json['sname']?.toString(),
//       price: json['price'] != null ? (json['price'] as num).toDouble() : null,
//       alias: json['alias'] as String?,
//       slug: json['slug'] as String?,
//       groupUnder: (json['group_under'] is Map)
//           ? json['group_under']['id'] as int?
//           : json['group_under'] as int?,
//       icon: json['icon'] as String?, // <-- get icon string directly
//     );
//   }

//   String get fullImageUrl {
//     if (icon == null || icon!.isEmpty) return '';
//     return '$image_URL${icon!.replaceAll('\\', '/')}';
//   }
// }
class CategoryModel {
  final int id;
  final String? name;
  final String? sname;
  final double? price;
  final String? alias;
  final String? slug;
  final int? groupUnder;
  final String? icon;

  CategoryModel({
    required this.id,
    this.name,
    this.sname,
    this.price,
    this.alias,
    this.slug,
    this.groupUnder,
    this.icon,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    print('🔄 Parsing Product JSON:');
    
    // Extract group_under ID
    int? groupUnderId;
    if (json['group_under'] is Map) {
      groupUnderId = json['group_under']['id'] as int?;
    } else if (json['group_under'] is int) {
      groupUnderId = json['group_under'] as int;
    }
    
    // Extract price - handle both String and num
    double? priceValue;
    if (json['price'] != null) {
      if (json['price'] is num) {
        priceValue = json['price'].toDouble();
      } else if (json['price'] is String) {
        priceValue = double.tryParse(json['price']);
      }
    }
    
    // Extract selling_price if price not available
    if (priceValue == null && json['selling_price'] != null) {
      if (json['selling_price'] is num) {
        priceValue = json['selling_price'].toDouble();
      } else if (json['selling_price'] is String) {
        priceValue = double.tryParse(json['selling_price']);
      }
    }
    
    return CategoryModel(
      id: json['id'] != null ? int.tryParse(json['id'].toString()) ?? 0 : 0,
      name: json['name']?.toString(),
      sname: json['sname']?.toString(),
      price: priceValue,
      alias: json['alias']?.toString(),
      slug: json['slug']?.toString(),
      groupUnder: groupUnderId,
      icon: json['icon']?.toString() ?? 
            json['image']?.toString() ??
            json['image_url']?.toString(),
    );
  }

  String get fullImageUrl {
    if (icon == null || icon!.isEmpty) return '';
    
    String imagePath = icon!;
    
    // If already a full URL, return as is
    if (imagePath.startsWith('http')) {
      return imagePath;
    }
    
    // Remove file:// protocol
    if (imagePath.startsWith('file://')) {
      imagePath = imagePath.replaceFirst('file://', '');
    }
    
    // Ensure it starts with /
    if (!imagePath.startsWith('/')) {
      imagePath = '/$imagePath';
    }
    
    // Create full URL - use media.exouzia.com for product images
    return 'https://media.exouzia.com$imagePath';
  }
  
  // Display price with ₹ symbol
  String get displayPrice {
    if (price == null) return '₹0';
    return '₹${price!.toStringAsFixed(2)}';
  }
}