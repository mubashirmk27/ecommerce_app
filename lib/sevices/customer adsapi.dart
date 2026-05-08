// import 'package:dio/dio.dart';
// import 'package:flutter_ecommerce_app/about/models/cstmrmodel.dart';
// import 'package:flutter_ecommerce_app/secrets.dart';



// class CustomeradsapiService {
//   static final Dio _dio = Dio(
//     BaseOptions(
//       baseUrl: BASE_URL,
//       connectTimeout: const Duration(seconds: 30),
//       receiveTimeout: const Duration(seconds: 30),
//       headers: {'Content-Type': 'application/json'},
//     ),
//   );

//   static Future<List<Address>> fetchcutmrAds(String token) async {
//     try {
//       final response = await _dio.get(
//         '/Account/customer-addresses',
//         options: Options(
//           headers: {'Authorization': 'Bearer $token'},
//         ),
//       );

//       print('Response: ${response.data}'); // debug

//       if (response.statusCode == 200 && response.data is List) {
//         final List<dynamic> data = response.data;
//         return data.map((item) => Address.fromJson(item)).toList();
//       } else {
//         throw Exception('Unexpected response format');
//       }
//     } catch (e) {
//       print(' Error fetching addresses: $e');
//       rethrow;
//     }
//   }
// }
