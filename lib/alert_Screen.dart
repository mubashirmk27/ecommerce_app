import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/colortheme.dart';

class AlertScreen extends StatefulWidget {
  const AlertScreen({super.key});

  @override
  State<AlertScreen> createState() => _AlertScreenState();
}

class _AlertScreenState extends State<AlertScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
           appBar: AppBar(
            title: Text('Notifications',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
          automaticallyImplyLeading: false, // Optional: hides default back button
          toolbarHeight: 80, // ✅ Increase height here
          backgroundColor: Colors.transparent,
          elevation: 0,
          flexibleSpace: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
             colors: Colortheme.theme[0]['color'],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha((0.1 * 255).toInt()),
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Logo
                Expanded(
          child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end, // ✅ Align to right
          children: [
            SizedBox(width: 4),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.search,color: Colors.white,size: 20,),
                 
                
              ],
            ),
          ],
        ),
          ),
        ),
        SizedBox(width: 4,),
        
                // Cart Icon
                Stack(
                  children: [
                    IconButton(
                      
                      icon: Icon(Icons.shopping_cart, color: Colors.white, size: 23),
                      onPressed: () {},
                      
                    ),
                    Positioned(
                      right: 8,
                      top: 8,
                      child: Container(
                        padding: EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          '0',
                          style: TextStyle(color: Colors.white, fontSize: 10),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
          ),
        ),
        
      ),
    );
  }
}