class FlairModel {
  final int id;
  final String title;
  final String subtitle;
  final String link1;
  final String link2;
  final int priority;
  final String? flair; // nullable
  final String? media; // nullable

  FlairModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.link1,
    required this.link2,
    required this.priority,
    this.flair,
    this.media,
  });

  // Factory method to create from JSON
  factory FlairModel.fromJson(Map<String, dynamic> json) {
    return FlairModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      subtitle: json['subtitle'] ?? '',
      link1: json['link1'] ?? '',
      link2: json['link2'] ?? '',
      priority: json['priority'] ?? 0,
      flair: json['flair'],
      media: json['media'],
    );
  }

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'subtitle': subtitle,
      'link1': link1,
      'link2': link2,
      'priority': priority,
      'flair': flair,
      'media': media,
    };
  }
}
