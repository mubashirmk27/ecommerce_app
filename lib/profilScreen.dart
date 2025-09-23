import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/screen/aboutscreen.dart';



import 'package:flutter_ecommerce_app/colortheme.dart';
import 'package:flutter_ecommerce_app/screen/site_feedbackscreen.dart';


class Profilscreen extends StatefulWidget {
  const Profilscreen({super.key});

  @override
  State<Profilscreen> createState() => _ProfilscreenState();
}

class _ProfilscreenState extends State<Profilscreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey[100],
        body: Column(
          children: [
            // Top Header with gradient and user avatar
            Container(
              height: 250,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: Colortheme.theme[0]['color'],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  // Top Right Cart Icon
                Stack(
  children: [
    IconButton(
      icon: const Icon(Icons.shopping_cart, color: Colors.white, size: 35),
      onPressed: () {},
    ),
    Positioned(
      right: 6,
      top: 6,
      child: Container(
        height: 20, // Increased height
        width: 20,  // Equal width for perfect circle
        decoration: const BoxDecoration(
          color: Colors.red,
          shape: BoxShape.circle,
        ),
        alignment: Alignment.center,
        child: const Text(
          '0', // You can make this dynamic later
          style: TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    ),
  ],
),

                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 35,
                        backgroundImage: AssetImage('assets/images/user.jpg'), // your avatar image
                      ),
                      const SizedBox(width: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Mubashir',
                            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'View and edit profile',
                            style: TextStyle(color: Colors.white70),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
      
            const SizedBox(height: 40),
      
            // Options List with card-like tiles
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: [
               buildProfileOption(
  icon: Icons.shopping_bag_outlined,
  title: 'My Orders',
  onTap: () {},
),

const SizedBox(height: 10),
buildProfileOption(
  icon: Icons.feedback, // Changed from info_outline
  title: 'Site feedback',
  onTap: () {
    Navigator.push(context, MaterialPageRoute(builder: (context)=>SiteFeedbackScreen()));
  },
),
const SizedBox(height: 10),
buildProfileOption(
  icon: Icons.info_outline, // Still suitable for "About"
  title: 'About',
  onTap: () {
    Navigator.push(context, MaterialPageRoute(builder: (context)=>AboutPage()));
  },
),
const SizedBox(height: 10),
buildProfileOption(
  icon:  Icons.location_on_outlined, // Changed from info_outline
  title: 'Customer Address',
  onTap: () {

  },
),
const SizedBox(height: 10),
buildProfileOption(
  icon: Icons.logout,
  title: 'Logout',
  color: Colors.red,
  textColor: Colors.red,
  onTap: () {
    // logout logic
  },
),

                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Custom Profile Option Card
  Widget buildProfileOption({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color? color,
    Color? textColor,
  }) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
          child: Row(
            children: [
              Icon(icon, color: color ?? Colors.black87),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    color: textColor ?? Colors.black87,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}
