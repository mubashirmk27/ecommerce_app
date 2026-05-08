// models/search_hint_model.dart

class SearchHint {
  final int id;
  final String name;
  final String? alias; 
  final String? icon; 
  final double? price; 

  SearchHint({
    required this.id,
    required this.name,
    this.alias,
    this.icon,
    this.price,
  });

  factory SearchHint.fromJson(Map<String, dynamic> json) {
    return SearchHint(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      alias: json['alias'] ?? json['name'],
      icon: json['icon'] ?? json['image'] ?? '',
      price: json['price'] != null 
          ? double.tryParse(json['price'].toString()) 
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'alias': alias,
      'icon': icon,
      'price': price,
    };
  }
}