class SlideModel {
  final String title;
  final String subTitle;
  final String desc;
  final String base64Image;
  final String fileLink;

  SlideModel({
    required this.title,
    required this.subTitle,
    required this.desc,
    required this.base64Image,
    required this.fileLink,
  });

  factory SlideModel.fromJson(Map<String, dynamic> json) {
  String base64Image = '';
  String fileLink = '';

  final fileData = json['file'];

  if (fileData is Map<String, dynamic>) {
    base64Image = (fileData['base64'] ?? '').toString();
    fileLink = (fileData['link'] ?? '').toString();
  } else if (fileData is String) {
    fileLink = fileData;
  }

  return SlideModel(
    title: (json['title'] ?? json['name'] ?? '').toString(),
    subTitle: (json['sub_title'] ?? json['subtitle'] ?? '').toString(),
    desc: (json['desc'] ?? json['description'] ?? '').toString(),
    base64Image: base64Image,
    fileLink: fileLink,
  );
}
}