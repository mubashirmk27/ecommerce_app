class Sitefeedback {
  final int id;
  final String? image1;
  final String? image2;
  final String? image3;
  final String? image4;
  final int rating;
  final String? description;
  final Product product;
  final User user;

  Sitefeedback({
    required this.id,
    required this.image1,
    required this.image2,
    required this.image3,
    required this.image4,
    required this.rating,
    this.description,    
    required this.product,
    required this.user,
  });

  factory Sitefeedback.fromJson(Map<String, dynamic> json) {
    return Sitefeedback(
      id: json['id'],
      image1: json['image1'],
      image2: json['image2'],
      image3: json['image3'],
      image4: json['image4'],
      rating: json['rating'],
      description: json['description'],
      product: Product.fromJson(json['product']),
      user: User.fromJson(json['user']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'image1': image1,
      'image2': image2,
      'image3': image3,
      'image4': image4,
      'rating': rating,
      'description': description,
      'product': product.toJson(),
      'user': user.toJson(),
    };
  }
}

class Product {
  final int id;
  final String alias;
  final String icon;
  final String description;

  Product({
    required this.id,
    required this.alias,
    required this.icon,
    required this.description,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      alias: json['alias'],
      icon: json['icon'],
      description: json['description'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'alias': alias,
      'icon': icon,
      'description': description,
    };
  }
}

class User {
  final int id;
  final String name;
  final String openingBalance;
  final String openingBalanceType;

  User({
    required this.id,
    required this.name,
    required this.openingBalance,
    required this.openingBalanceType,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      openingBalance: json['openingBalance'],
      openingBalanceType: json['openingBalanceType'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'openingBalance': openingBalance,
      'openingBalanceType': openingBalanceType,
    };
  }
}
