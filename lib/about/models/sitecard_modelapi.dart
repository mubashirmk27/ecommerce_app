class SiteCard {
  final int id;
  final String image;
  final String name;
  final DateTime expireDate;
  final bool isThirdParty;

  SiteCard({
    required this.id,
    required this.image,
    required this.name,
    required this.expireDate,
    required this.isThirdParty,
  });

  // JSON → Model
  factory SiteCard.fromJson(Map<String, dynamic> json) {
    return SiteCard(
      id: json['id'],
      image: json['image'],
      name: json['name'],
      expireDate: DateTime.parse(json['expire_date']),
      isThirdParty: json['is_thirdparty'],
    );
  }

  // Model → JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'image': image,
      'name': name,
      'expire_date': expireDate.toIso8601String(),
      'is_thirdparty': isThirdParty,
    };
  }
}
