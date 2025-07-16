class ServiceModels {
  final int? id;
  final String title;
  final String? description;
  final String? category;
  final double? price;
  final String? currency;
  final String? thumbnail;
  final double? rating;
  final int? ratingCount;

  ServiceModels({
    this.id,
    required this.title,
    this.description,
    this.category,
    this.price,
    this.currency,
    this.thumbnail,
    this.rating,
    this.ratingCount,
  });

  factory ServiceModels.fromJson(Map<String, dynamic> json) {
    // For Google Books nested fields
    final volumeInfo = json['volumeInfo'] ?? {};
    final saleInfo = json['saleInfo'] ?? {};
    final listPrice = saleInfo['listPrice'] ?? {};

    // Safe category parsing
    String? category;
    final catList = volumeInfo['categories'];
    if (catList is List) {
      category = catList.join(', ');
    } else if (catList is String) {
      category = catList;
    }

    return ServiceModels(
      id: json['id'] is int ? json['id'] : null,
      title: json['title'] ??
          json['name'] ??
          volumeInfo['title'] ??
          'No Title',
      description: json['description'] ?? volumeInfo['description'],
      category: json['category'] ??
          json['product_type'] ??
          category,
      price: _parsePrice(
        json['price'] ??
            listPrice['amount'], // ✅ Google Books price
      ),
      currency: json['currency'] ??
          listPrice['currencyCode'] ?? // ✅ Google Books currency
          'USD',
      thumbnail: json['thumbnail'] ??
          json['image_link'] ?? // Makeup API
          json['image'] ??
          volumeInfo['imageLinks']?['thumbnail'],
      rating: (json['rating'] is Map)
          ? (json['rating']['rate'] as num?)?.toDouble()
          : (json['rating'] as num?)?.toDouble(),
      ratingCount: (json['rating'] is Map)
          ? json['rating']['count']
          : null,
    );
  }

  static double? _parsePrice(dynamic value) {
    if (value is num) return value.toDouble();
    if (value is String) return double.tryParse(value);
    return null;
  }
}
