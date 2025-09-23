class SocialMediaIcon {
  final int id;
  final String icon;
  final String title;
  final String link;
  final IconResponse iconResponse;

  SocialMediaIcon({
    required this.id,
    required this.icon,
    required this.title,
    required this.link,
    required this.iconResponse,
  });

  factory SocialMediaIcon.fromJson(Map<String, dynamic> json) {
    return SocialMediaIcon(
      id: json['id'] ?? 0, // default 0 if null
      icon: json['icon'] ?? '',
      title: json['title'] ?? '',
      link: json['link'] ?? '',
      iconResponse: json['icon_response'] != null
          ? IconResponse.fromJson(json['icon_response'])
          : IconResponse.empty(), // fallback if null
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'icon': icon,
      'title': title,
      'link': link,
      'icon_response': iconResponse.toJson(),
    };
  }
}

class IconResponse {
  final String name;
  final String originalName;
  final String link;
  final String type;
  final String base64;

  IconResponse({
    required this.name,
    required this.originalName,
    required this.link,
    required this.type,
    required this.base64,
  });

  factory IconResponse.fromJson(Map<String, dynamic> json) {
    return IconResponse(
      name: json['name'] ?? '',
      originalName: json['originalName'] ?? '',
      link: json['link'] ?? '',
      type: json['type'] ?? '',
      base64: json['base64'] ?? '',
    );
  }

  // Fallback empty object if icon_response is null
  factory IconResponse.empty() {
    return IconResponse(
      name: '',
      originalName: '',
      link: '',
      type: '',
      base64: '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'originalName': originalName,
      'link': link,
      'type': type,
      'base64': base64,
    };
  }
}
