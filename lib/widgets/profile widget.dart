import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/screen/aboutscreen.dart';
import 'package:flutter_ecommerce_app/screen/loginpage.dart';
import 'package:flutter_ecommerce_app/screen/privacy_polcy.dart';

class ProfileOptionsList extends StatelessWidget {
  const ProfileOptionsList({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> options = [
      {
        'icon': Icons.info_outline,
        'title': 'About',
        'color': const Color(0xFF2B2F73),
        'onTap': () {
        Navigator.push(context,MaterialPageRoute(builder: (context)=>AboutPage()));
        },
      },
      {
        'icon': Icons.location_on_outlined,
        'title': 'Customer Address',
        'color': const Color(0xFF2B2F73),
        'onTap': () {
         
        },
      },
      {
        'icon': Icons.privacy_tip_outlined,
        'title': 'Privacy & Policy',
        'color': const Color(0xFF2B2F73),
        'onTap': () {
            Navigator.push(context,MaterialPageRoute(builder: (context)=>PrivacyPolcy()));
        },
      },
      {
  'icon': Icons.history,
  'title': 'My Activity',
  'color': const Color(0xFF2B2F73),
  'onTap': () {
   
  },
},
{
  'icon': Icons.rate_review_outlined,
  'title': 'My Reviews',
  'color': const Color(0xFF2B2F73),
  'onTap': () {
    
  },
},
{
  'icon': Icons.description_outlined,
  'title': 'Terms & Conditions',
  'color': const Color(0xFF2B2F73),
  'onTap': () {
    // Navigate to Terms page
  },
},
{
  'icon': Icons.notifications_outlined,
  'title': 'Notifications',
  'color': const Color(0xFF2B2F73),
  'onTap': () {
    // Navigate to Notification screen
  },
},


     
    ];

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
         
          boxShadow: [
            BoxShadow(
              color: Colors.black12.withOpacity(0.1),
              blurRadius: 10,
              spreadRadius: 2,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Heading
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Text(
                "Settings",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ),
            const Divider(height: 1, color: Colors.grey),
    
            ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: options.length,
              separatorBuilder: (_, __) => const SizedBox(height: 1),
              itemBuilder: (context, index) {
                final item = options[index];
                return ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  tileColor: Colors.white,
                  leading: Icon(
                    item['icon'],
                    color: item['color'] ?? Colors.black,
                  ),
                  title: Text(
                    item['title'],
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: Colors.black,
                    ),
                  ),
                  trailing: const Icon(
                    Icons.arrow_forward_ios,
                    size: 12,
                    color: Colors.grey,
                  ),
                  onTap: item['onTap'],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
