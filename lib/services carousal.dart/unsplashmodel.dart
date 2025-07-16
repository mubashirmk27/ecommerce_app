// models/slide_model.dart

class SlideModel {
  final String title;
  final String subTitle;
  final String desc;
  final String base64Image;

  SlideModel({
    required this.title,
    required this.subTitle,
    required this.desc,
    required this.base64Image,
  });

  factory SlideModel.fromJson(Map<String, dynamic> json) {
    return SlideModel(
      title: json['title'] ?? '',
      subTitle: json['sub_title'] ?? '',
      desc: json['desc'] ?? '',
      base64Image: json['file_response']['base64'] ?? '',
    );
  }
}
