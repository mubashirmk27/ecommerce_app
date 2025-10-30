class SocialMediaIcon {
  final int id;
  final String icon; // direct string, no IconResponse
  final String title;
  final String link;

  SocialMediaIcon({
    required this.id,
    required this.icon,
    required this.title,
    required this.link,
  });

  factory SocialMediaIcon.fromJson(Map<String, dynamic> json) {
  String iconPath = '';
  if (json['icon'] != null && json['icon'].toString().isNotEmpty) {
    iconPath = json['icon'];
  } else if (json['icon_response'] != null) {
    iconPath = json['icon_response']['link'] ?? '';
  }

  return SocialMediaIcon(
    id: json['id'] ?? 0,
    icon: iconPath,
    title: json['title'] ?? '',
    link: json['link'] ?? '',
  );
}

}
