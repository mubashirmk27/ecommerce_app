class Blog {
  final int id;
  final String head;
  final String imageUrl;
  final String paragraph1;
  final String? videoUrl;

  Blog({
    required this.id,
    required this.head,
    required this.paragraph1,
    required this.imageUrl,
    this.videoUrl,
  });

  factory Blog.fromJson(Map<String, dynamic> json) {
    return Blog(
      id: json['id'],
      head: json['head'] ?? '',
      paragraph1: json['paragraph_1'] ?? '',
      imageUrl: json['image_url'] ?? '', 
   videoUrl: json['videourl'], 
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'head': head,
      'paragraph_1': paragraph1,
      'image_url': imageUrl,
      'video_url': videoUrl,
    };
  }
}
