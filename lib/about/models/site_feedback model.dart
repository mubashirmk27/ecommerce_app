class SiteFeedback {
  final int id;
  final String email;
  final String whatsapp;
  final String contact;
  final String title;
  final String message;
  final String link;
  final String type;
  final String status;

  SiteFeedback({
    required this.id,
    required this.email,
    required this.whatsapp,
    required this.contact,
    required this.title,
    required this.message,
    required this.link,
    required this.type,
    required this.status,
  });

  factory SiteFeedback.fromJson(Map<String, dynamic> json) {
    return SiteFeedback(
      id: json['id'],
      email: json['email'] ?? '',
      whatsapp: json['whatsapp'] ?? '',
      contact: json['contact'] ?? '',
      title: json['title'] ?? '',
      message: json['message'] ?? '',
      link: json['link'] ?? '',
      type: json['type'] ?? '',
      status: json['status'] ?? '',
    );
  }
}
