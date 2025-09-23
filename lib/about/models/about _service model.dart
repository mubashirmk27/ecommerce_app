class AboutService {
  final int id;
  final String title;
  final String description;
  final String imageUrl; 

  AboutService({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl, 
  });

  factory AboutService.fromJson(Map<String, dynamic> json) {
    return AboutService(
      id: json['id'],
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      imageUrl: json['image'] ?? '', 
    );
  }
}
