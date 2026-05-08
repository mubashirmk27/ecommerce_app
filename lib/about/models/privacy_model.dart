class PrivacyModel {
  final int? id;
  final String? policy1;
  final String? policy2;
  final String? policy3;
  final String? privacy1;
  final String? privacy2;
  final String? privacy3;
  final String? cookies;
  final String? terms1;
  final String? terms2;
  final String? terms3;
  final String? supportPerson;
  final String? contact;
  final String? email;
  final String? accountDeleteURL;

  PrivacyModel({
    this.id,
    this.policy1,
    this.policy2,
    this.policy3,
    this.privacy1,
    this.privacy2,
    this.privacy3,
    this.cookies,
    this.terms1,
    this.terms2,
    this.terms3,
    this.supportPerson,
    this.contact,
    this.email,
    this.accountDeleteURL,
  });

  factory PrivacyModel.fromJson(Map<String, dynamic> json) {
    return PrivacyModel(
      id: json["id"],
      policy1: json["policy1"],
      policy2: json["policy2"],
      policy3: json["policy3"],
      privacy1: json["privacy1"],
      privacy2: json["privacy2"],
      privacy3: json["privacy3"],
      cookies: json["cookies"],
      terms1: json["terms1"],
      terms2: json["terms2"],
      terms3: json["terms3"],
      supportPerson: json["supportPerson"],
      contact: json["contact"],
      email: json["email"],
      accountDeleteURL: json["accountDeleteURL"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "policy1": policy1,
      "policy2": policy2,
      "policy3": policy3,
      "privacy1": privacy1,
      "privacy2": privacy2,
      "privacy3": privacy3,
      "cookies": cookies,
      "terms1": terms1,
      "terms2": terms2,
      "terms3": terms3,
      "supportPerson": supportPerson,
      "contact": contact,
      "email": email,
      "accountDeleteURL": accountDeleteURL,
    };
  }
}
