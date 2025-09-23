class Blog {
  final int id;
  final String date;
  final String head;
  final String subHead;
  final String description;
  final String paragraph1;
  final String paragraph2;
  final String paragraph3;
  final String? imageBanner;
  final String? image1;
  final String? image2;
  final String? image3;
  final String? videoUrl;
  final int user;
  final int like;
  final int category;
  final bool isActive;

  Blog({
    required this.id,
    required this.date,
    required this.head,
    required this.subHead,
    required this.description,
    required this.paragraph1,
    required this.paragraph2,
    required this.paragraph3,
    this.imageBanner,
    this.image1,
    this.image2,
    this.image3,
    this.videoUrl,
    required this.user,
    required this.like,
    required this.category,
    required this.isActive,
  });

  factory Blog.fromJson(Map<String, dynamic> json) {
    return Blog(
      id: json['id'] ?? 0,
      date: json['date'] ?? '',
      head: json['head'] ?? '',
      subHead: json['sub_head'] ?? '',
      description: json['description'] ?? '',
      paragraph1: json['paragraph_1'] ?? '',
      paragraph2: json['paragraph_2'] ?? '',
      paragraph3: json['paragraph_3'] ?? '',
      imageBanner: json['imagebanner'],
      image1: json['image1'],
      image2: json['image2'],
      image3: json['image3'],
      videoUrl: json['videourl'],
      user: json['user'] ?? 0,
      like: json['like'] ?? 0,
      category: json['category'] ?? 0,
      isActive: json['is_active'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'date': date,
      'head': head,
      'sub_head': subHead,
      'description': description,
      'paragraph_1': paragraph1,
      'paragraph_2': paragraph2,
      'paragraph_3': paragraph3,
      'imagebanner': imageBanner,
      'image1': image1,
      'image2': image2,
      'image3': image3,
      'videourl': videoUrl,
      'user': user,
      'like': like,
      'category': category,
      'is_active': isActive,
    };
  }
}
