import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/about/models/privacy_model.dart';
import 'package:flutter_ecommerce_app/sevices/privacy_service.dart';
import 'package:flutter_ecommerce_app/widgets/color.dart';

class PrivacyPolcy extends StatefulWidget {
  const PrivacyPolcy({super.key});

  @override
  State<PrivacyPolcy> createState() => _PrivacyPolcyState();
}

class _PrivacyPolcyState extends State<PrivacyPolcy> {
  late Future<List<PrivacyModel>> _futureData;

  @override
  void initState() {
    super.initState();
    _futureData = PrivacyServiceApi().fetchPrivacyData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: kcolor, // Flipkart blue
        title: const Text(
          "Privacy & Policy",
          style: TextStyle(
            color: Colors.white,

            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: const Icon(Icons.arrow_back, color: Colors.white),
        ),
      ),

      body: FutureBuilder<List<PrivacyModel>>(
        future: _futureData,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError || !snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text(
                "Failed to load privacy policy",
                style: TextStyle(color: Colors.red),
              ),
            );
          }

          final privacy = snapshot.data!.first;

          return ListView(
            padding: const EdgeInsets.all(12),
            children: [
              _section("Policy 1", privacy.policy1, Icons.privacy_tip),
              _section("Policy 2", privacy.policy2, Icons.privacy_tip_outlined),
              _section("Policy 3", privacy.policy3, Icons.shield),

              _header("Privacy Information"),
              _section("Privacy 1", privacy.privacy1, Icons.info),
              _section("Privacy 2", privacy.privacy2, Icons.info_outline),
              _section("Privacy 3", privacy.privacy3, Icons.security),

              _header("Cookies"),
              _section("Cookies", privacy.cookies, Icons.cookie),

              _header("Terms & Conditions"),
              _section("Terms 1", privacy.terms1, Icons.description),
              _section("Terms 2", privacy.terms2, Icons.article),
              _section("Terms 3", privacy.terms3, Icons.library_books),

              _header("Support"),
              _section("Support Person", privacy.supportPerson, Icons.person),
              _section("Contact", privacy.contact, Icons.call),
              _section("Email", privacy.email, Icons.email),

              _header("Account"),
              _section("Account Delete URL", privacy.accountDeleteURL, Icons.link),
            ],
          );
        },
      ),
    );
  }

  // Header between groups
  Widget _header(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 6),
      child: Text(
        title,
        style: TextStyle(
          color: kcolor,
          fontSize: 16,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  // Flipkart-style card section
  Widget _section(String title, String? text, IconData icon) {
    if (text == null || text.isEmpty) return const SizedBox();

    return Container(
      padding: const EdgeInsets.all(14),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            spreadRadius: 1,
            blurRadius: 5,
          )
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: kcolor, size: 26),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  text,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade800,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
