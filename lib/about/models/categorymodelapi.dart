import 'package:flutter_ecommerce_app/secrets.dart';

class CategoryModel {
  final int id;
  final String name;
  final String sname;
  final double? price;
  final String? alias;
  final String? slug;
  final int? groupUnder;
  final String? icon; // <-- just a string path

  CategoryModel({
    required this.id,
    required this.name,
    required this.sname,
    this.price,
    this.alias,
    this.slug,
    this.groupUnder,
    this.icon,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] as int,
      name: json['name'] as String,
      sname: json['sname'] as String,
      price: json['price'] != null ? (json['price'] as num).toDouble() : null,
      alias: json['alias'] as String?,
      slug: json['slug'] as String?,
      groupUnder: (json['group_under'] is Map)
          ? json['group_under']['id'] as int?
          : json['group_under'] as int?,
      icon: json['icon'] as String?, // <-- get icon string directly
    );
  }

  String get fullImageUrl {
    if (icon == null || icon!.isEmpty) return '';
    return '$image_URL${icon!.replaceAll('\\', '/')}';
  }
}
