class AboutService {
  final int id;
  final String title;
  final String para1;
  final String para2;
  final String para3;
  final String img1;
  final String img2;
  final String img3;

  AboutService({
    required this.id,
    required this.title,
    required this.para1,
    required this.para2,
    required this.para3,
    required this.img1,
    required this.img2,
    required this.img3,
  });

  factory AboutService.fromJson(Map<String, dynamic> json) {
    return AboutService(
      id: json['id'],
      title: json['title'] ?? '',
      para1: json['para1'] ?? '',
      para2: json['para2'] ?? '',
      para3: json['para3'] ?? '',
      img1: json['img1'] ?? '',
      img2: json['img2'] ?? '',
      img3: json['img3'] ?? '',
    );
  }
}
