import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/colortheme.dart';

class Profilscreen extends StatefulWidget {
  const Profilscreen({super.key});

  @override
  State<Profilscreen> createState() => _ProfilscreenState();
}

class _ProfilscreenState extends State<Profilscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: 200,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: Colortheme.theme[0]['color'], // ✅ Correct usage
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 40.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end, // ✅ Align to right
              children: [
                Icon(Icons.shopping_cart, color: Colors.white, size: 28),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
