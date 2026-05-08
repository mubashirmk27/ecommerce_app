class FeatureProduct {
  int id;
  Product product;
  DateTime expiryDate;

  FeatureProduct({
    required this.id,
    required this.product,
    required this.expiryDate,
  });

  factory FeatureProduct.fromJson(Map<String, dynamic> json) {
    return FeatureProduct(
      id: json['id'],
      product: Product.fromJson(json['product']),
      expiryDate: DateTime.parse(json['expiry_date']), // FIXED
    );
  }
}
class Product {
  int id;
  String icon;
  String? video;
  dynamic vendorName;
  String description;
  String sdescription;
  String alias;
  int price;
  String discount;
  int maxStock;
  int minStock;
  String slug;
  String points;
  String details;
  String cost;
  bool isActive;
  bool isBatch;
  bool isEcommerceProduct;
  dynamic vendor;
  BaseUom baseUom;
  ProductGroup productGroup;
  dynamic tax;
  List<dynamic> openingStock;

  Product({
    required this.id,
    required this.icon,
    required this.video,
    required this.vendorName,
    required this.description,
    required this.sdescription,
    required this.alias,
    required this.price,
    required this.discount,
    required this.maxStock,
    required this.minStock,
    required this.slug,
    required this.points,
    required this.details,
    required this.cost,
    required this.isActive,
    required this.isBatch,
    required this.isEcommerceProduct,
    required this.vendor,
    required this.baseUom,
    required this.productGroup,
    required this.tax,
    required this.openingStock,
  });
factory Product.fromJson(Map<String, dynamic> json) {
  return Product(
    id: json['id'],
    icon: json['icon'] ?? '',
    video: json['video'],
    vendorName: json['vendor_name'],
    description: json['description'] ?? '',
    sdescription: json['sdescription'] ?? '',
    alias: json['alias'] ?? '',
    price: json['price'] ?? 0,
    discount: json['discount'] ?? '',
    maxStock: json['max_stock'] ?? 0,
    minStock: json['min_stock'] ?? 0,
    slug: json['slug'] ?? '',
    points: json['points'] ?? '',
    details: json['details'] ?? '',
    cost: json['cost'] ?? '',
    isActive: json['is_active'] ?? false,
    isBatch: json['is_batch'] ?? false,
    isEcommerceProduct: json['is_ecommerce_product'] ?? false,
    vendor: json['vendor'],

    baseUom: json['base_uom'] != null
        ? BaseUom.fromJson(json['base_uom'])
        : BaseUom(id: 0, name: ''),

    productGroup: json['product_group'] != null
        ? ProductGroup.fromJson(json['product_group'])
        : ProductGroup(id: 0, name: ''),

    tax: json['tax'],
    openingStock: json['opening_stock'] ?? [],
  );
}

  }

class BaseUom {
  int id;
  String name;

  BaseUom({required this.id, required this.name});

  factory BaseUom.fromJson(Map<String, dynamic> json) {
    return BaseUom(
      id: json['id'],
      name: json['name'] ?? '',
    );
  }
}
class ProductGroup {
  int id;
  String name;

  ProductGroup({required this.id, required this.name});

  factory ProductGroup.fromJson(Map<String, dynamic> json) {
    return ProductGroup(
      id: json['id'],
      name: json['name'] ?? '',
    );
  }
}
