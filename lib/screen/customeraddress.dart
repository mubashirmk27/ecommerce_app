// import 'package:flutter/material.dart';
// import 'package:flutter_ecommerce_app/about/models/cstmrmodel.dart';

// import 'package:flutter_ecommerce_app/sevices/customer%20adsapi.dart';

// class CustomerAddressScreen extends StatefulWidget {
//   const CustomerAddressScreen({super.key});

//   @override
//   State<CustomerAddressScreen> createState() => _CustomerAddressScreenState();
// }

// class _CustomerAddressScreenState extends State<CustomerAddressScreen> {
//   late Future<List<Address>> _futureAddresses;

//   @override
//   void initState() {
//     super.initState();
//     final String token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ0b2tlbl90eXBlIjoiYWNjZXNzIiwiZXhwIjoxNzU2MTgyMjQ0LCJpYXQiOjE3NTYwOTU4NDQsImp0aSI6IjBiYmM3M2FiODAxNzQ4ZWM5OTc3YzYxZWY0Mjg0MDRjIiwidXNlcl9pZCI6IjkifQ.YibMfo66bWvZSJP_UBqf5GWooiOOo7YVpKpzZCPl1oM";
//     _futureAddresses = CustomeradsapiService.fetchcutmrAds(token);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[100],
//       appBar: AppBar(
//         title: const Text("My Addresses"),
//         centerTitle: true,
       
//         elevation: 0,
//       ),
//       body: FutureBuilder<List<Address>>(
//         future: _futureAddresses,
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator());
//           } else if (snapshot.hasError) {
//             return Center(child: Text("Error: ${snapshot.error}"));
//           } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
//             return const Center(child: Text("No addresses found"));
//           }

//           final addresses = snapshot.data!;
//           return ListView.builder(
//             padding: const EdgeInsets.all(16),
//             itemCount: addresses.length,
//             itemBuilder: (context, index) {
//               final address = addresses[index];
//               return buildAddressTile(address);
//             },
//           );
//         },
//       ),
//     );
//   }

//   Widget buildAddressTile(Address address) {
//     return Card(
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(20),
//       ),
//       elevation: 3,
//       margin: const EdgeInsets.only(bottom: 16),
//       shadowColor: Colors.blueAccent.withOpacity(0.2),
//       child: Container(
//         padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
//         child: Row(
//           children: [
//             CircleAvatar(
//               radius: 24,
//               backgroundColor: Colors.blueAccent.withOpacity(0.1),
//               child: Icon(
//                 address.type.toLowerCase() == "home"
//                     ? Icons.home_outlined
//                     : Icons.work_outline,
//                 color: Color(0xFF2B2F73),

//                 size: 28,
//               ),
//             ),
//             const SizedBox(width: 16),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     address.type,
//                     style: const TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black87,
//                     ),
//                   ),
//                   const SizedBox(height: 6),
//                   Text(
//                     address.address,
//                     style: const TextStyle(
//                       color: Colors.grey,
//                       fontSize: 14,
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     "Contact: ${address.contact}",
//                     style: const TextStyle(
//                       color: Colors.grey,
//                       fontSize: 12,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             const Icon(
//               Icons.arrow_forward_ios,
//               size: 18,
//               color: Colors.grey,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
