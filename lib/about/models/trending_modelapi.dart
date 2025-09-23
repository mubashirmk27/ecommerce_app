class TrendingTag {
  final int id;
  final String title;
  final String expireDate;
  final String description;

  TrendingTag({
    required this.id,
    required this.title,
    required this.expireDate,
    required this.description,
  });

  factory TrendingTag.fromJson(Map<String, dynamic> json) {
    return TrendingTag(
      id: json['id'],
      title: json['title'],
      expireDate: json['expire_date'],
      description: json['description'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'expire_date': expireDate,
      'description': description,
    };
  }
}
