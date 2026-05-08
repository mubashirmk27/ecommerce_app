// class Address {
//   final int id;
//   final String address;
//   final int contact;
//   final String type;
//   final int customer;

//   Address({
//     required this.id,
//     required this.address,
//     required this.contact,
//     required this.type,
//     required this.customer,
//   });

//   factory Address.fromJson(Map<String, dynamic> json) {
//     return Address(
//       id: json['id'] ?? 0,
//       address: json['address'] ?? '',
//       contact: int.tryParse(json['contact'].toString()) ?? 0,
//       type: json['type'] ?? '',
//       customer: json['customer'] ?? 0,
//     );
//   }

//   Map<String, dynamic> toJson() => {
//         'id': id,
//         'address': address,
//         'contact': contact,
//         'type': type,
//         'customer': customer,
//       };
// }
