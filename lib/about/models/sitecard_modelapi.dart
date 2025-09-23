class SiteCardModel {
  final int id;
  final SiteCardImage image;
  final String imageType;
  final String name;
  final String expireDate;
  final bool isThirdParty;

  SiteCardModel({
    required this.id,
    required this.image,
    required this.imageType,
    required this.name,
    required this.expireDate,
    required this.isThirdParty,
  });

  factory SiteCardModel.fromJson(Map<String, dynamic> json) {
    return SiteCardModel(
      id: json['id'],
      image: SiteCardImage.fromJson(json['image']),
      imageType: json['image_type'],
      name: json['name'],
      expireDate: json['expire_date'],
      isThirdParty: json['is_thirdparty'],
    );
  }
}

class SiteCardImage {
  final String name;
  final String originalName;
  final String link;
  final String type;

  SiteCardImage({
    required this.name,
    required this.originalName,
    required this.link,
    required this.type,
  });

  factory SiteCardImage.fromJson(Map<String, dynamic> json) {
    return SiteCardImage(
      name: json['name'],
      originalName: json['originalName'],
      link: json['link'],
      type: json['type'],
    );
  }
}
