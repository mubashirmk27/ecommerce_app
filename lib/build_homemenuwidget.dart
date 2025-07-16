import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/Home_page.dart';
import 'package:flutter_ecommerce_app/alert_Screen.dart';
import 'package:flutter_ecommerce_app/build_flashy_flashytabbar_widget.dart';
import 'package:flutter_ecommerce_app/profilScreen.dart';
import 'package:flutter_ecommerce_app/wishlist_screen.dart';


class BuildHomeMenu extends StatefulWidget {
  const BuildHomeMenu({super.key});
  @override
  State<BuildHomeMenu> createState() => _BuildHomeMenuState();
}
class _BuildHomeMenuState extends State<BuildHomeMenu> {
  int _selectedIndex = 0;

 
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;     
    });
  }
  List<Widget> tabItems = [
    Homepage(),
    WishlistScreen(),
    AlertScreen(),
    Profilscreen(),
  ];
  @override
  void initState() {
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(
          child: tabItems[_selectedIndex],
        ),
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF2B2F73), Color(0xFF4A4F9C)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha((0.2 * 255).toInt()),
                blurRadius: 10,
                offset: Offset(0, -2),
              ),
            ],
          ),
          child: BottomNavigationBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            type: BottomNavigationBarType.fixed,
            selectedItemColor: Colors.amber[300],
            unselectedItemColor: Colors.grey[400],
            selectedLabelStyle: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            unselectedLabelStyle: TextStyle(fontSize: 10),
            currentIndex: _selectedIndex,
          
            onTap: _onItemTapped,
            items: [ 
              BottomNavigationBarItem( 
                icon: Icon(Icons.home_outlined),
                activeIcon: 
                Icon(Icons.home_filled, size: 24),
                label: 'Home',
                
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.favorite_border),
                activeIcon: Icon(Icons.favorite, size: 24),
                label: 'Wishlist',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.notifications_none),
                activeIcon: Icon(Icons.notifications, size: 24),
                label: 'Notifications',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_outline),
                activeIcon: Icon(Icons.person, size: 24),
                label: 'Profile',
              ),
            ],
          ),
      
      ),
      )
    );
  }
}


 