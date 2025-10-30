class Blog {
  final int id;
  final DateTime date;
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
  final UserDetails userDetails;
  final int like;
  final CategoryDetails categoryDetails;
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
    required this.userDetails,
    required this.like,
    required this.categoryDetails,
    required this.isActive,
  });

  factory Blog.fromJson(Map<String, dynamic> json) {
    return Blog(
      id: json['id'],
      date: DateTime.parse(json['date']),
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
      userDetails: UserDetails.fromJson(json['user_details']),
      like: json['like'] ?? 0,
      categoryDetails: CategoryDetails.fromJson(json['category_details']),
      isActive: json['is_active'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'date': date.toIso8601String(),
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
      'user_details': userDetails.toJson(),
      'like': like,
      'category_details': categoryDetails.toJson(),
      'is_active': isActive,
    };
  }
}

class UserDetails {
  final int id;
  final String username;
  final String email;
  final List<Role> roles;

  UserDetails({
    required this.id,
    required this.username,
    required this.email,
    required this.roles,
  });

  factory UserDetails.fromJson(Map<String, dynamic> json) {
    return UserDetails(
      id: json['id'],
      username: json['username'] ?? '',
      email: json['email'] ?? '',
      roles: (json['roles'] as List<dynamic>)
          .map((role) => Role.fromJson(role))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'email': email,
      'roles': roles.map((r) => r.toJson()).toList(),
    };
  }
}

class Role {
  final int id;
  final String name;

  Role({required this.id, required this.name});

  factory Role.fromJson(Map<String, dynamic> json) {
    return Role(
      id: json['id'],
      name: json['name'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}

class CategoryDetails {
  final int id;
  final String title;

  CategoryDetails({required this.id, required this.title});

  factory CategoryDetails.fromJson(Map<String, dynamic> json) {
    return CategoryDetails(
      id: json['id'],
      title: json['title'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'title': title};
  }
}
