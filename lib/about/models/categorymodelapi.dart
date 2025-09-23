class CategoryModel {
  final int id;
  final String name;
  final String sname;
  final double? price;
  final String? alias;
  final String? slug;
  final int? groupUnder;
  final CategoryModelIcon? icon;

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
      groupUnder: json['group_under'] as int?,
      icon: json['icon'] != null 
          ? CategoryModelIcon.fromJson(json['icon']) 
          : null,
    );
  }
}
class CategoryModelIcon {
  final String name;
  final String originalName;
  final String link;
  final String type;
  final String base64;
  final String url;

  CategoryModelIcon({
    required this.name,
    required this.originalName,
    required this.link,
    required this.type,
    required this.base64,
    required this.url,
  });

  factory CategoryModelIcon.fromJson(Map<String, dynamic> json) {
    return CategoryModelIcon(
      name: json['name'] as String,
      originalName: json['originalName'] as String,
      link: json['link'] as String,
      type: json['type'] as String,
      base64: json['base64'] as String,
      url: json['url'] ?? '', 
    );
  }

  String get fullUrl => 'http://192.168.1.45:8000${link.replaceAll('\\', '/')}';
}