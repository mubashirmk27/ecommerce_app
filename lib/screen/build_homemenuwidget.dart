import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/Home_page.dart';
import 'package:flutter_ecommerce_app/screen/alert_Screen.dart';
import 'package:flutter_ecommerce_app/screen/profilScreen.dart';
import 'package:flutter_ecommerce_app/screen/loginpage.dart';
import 'package:flutter_ecommerce_app/screen/wishlist_screen.dart';
import 'package:flutter_ecommerce_app/sevices/auth_service.dart';

class BuildHomeMenu extends StatefulWidget {
  const BuildHomeMenu({super.key});

  @override
  State<BuildHomeMenu> createState() => _BuildHomeMenuState();
}

class _BuildHomeMenuState extends State<BuildHomeMenu> {
  int _selectedIndex = 0;
  final AuthService _authService = AuthService();

  bool _isTimerStarted = false;
  bool _isUserLoggedIn = false;
  bool _popupShown = false;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  final List<Widget> tabItems = [
    Homepage(),
    WishlistScreen(),
    AlertScreen(),
    Profilscreen(),
  ];

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    _isUserLoggedIn = await _authService.isLoggedIn();
  }

  void _startLoginCheckTimer() {
    if (_isTimerStarted || _popupShown) return;
    _isTimerStarted = true;

    // First 2-minute delay
    Future.delayed(const Duration(minutes: 2), _checkAndShowPopup);
  }

  Future<void> _checkAndShowPopup() async {
    _isUserLoggedIn = await _authService.isLoggedIn();

    if (!_isUserLoggedIn && mounted && !_popupShown) {
      _showCustomLoginPopup();
      _repeatPopupEveryMinute();
    }
  }

  void _repeatPopupEveryMinute() async {
    while (mounted) {
      await Future.delayed(const Duration(minutes: 1));
      _isUserLoggedIn = await _authService.isLoggedIn();
      if (_isUserLoggedIn) {
        _popupShown = false;
        break;
      }
      if (mounted && !_popupShown) {
        _showCustomLoginPopup();
      }
    }
  }

  void _showCustomLoginPopup() {
    if (!mounted || _popupShown) return;
    
    _popupShown = true;
    
    showDialog(
      context: context,
      barrierDismissible: false, // Prevent closing by tapping outside
      builder: (context) => _buildCustomLoginDialog(),
    ).then((value) {
      _popupShown = false;
    });
  }

  Widget _buildCustomLoginDialog() {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      elevation: 10,
      backgroundColor: Colors.transparent,
      child: Container(
        width: MediaQuery.of(context).size.width * 0.85,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header with gradient
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF2B2F73), Color(0xFF4A4F9C)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.person_outline,
                      color: Colors.white,
                      size: 40,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Join Our Community!',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'Unlock exclusive features',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            
            // Content
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _buildFeatureRow(Icons.favorite, 'Save your favorite items'),
                  const SizedBox(height: 12),
                  _buildFeatureRow(Icons.notifications, 'Get personalized alerts'),
                  const SizedBox(height: 12),
                  _buildFeatureRow(Icons.shopping_bag, 'Faster checkout'),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.amber[50],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.amber[300]!),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.star, color: Colors.amber[700], size: 20),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'New users get 10% off first purchase!',
                            style: TextStyle(
                              color: Colors.amber[800],
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            // Buttons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        _scheduleNextPopup();
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.grey[700],
                        side: BorderSide(color: Colors.grey[300]!),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Maybe Later',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => LoginPage(),
        )
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2B2F73),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 2,
                      ),
                      child: const Text(
                        'Login Now',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            // Skip option
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _cancelAllPopups();
              },
              child: const Text(
                "Don't show again",
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureRow(IconData icon, String text) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: const Color(0xFF2B2F73).withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: const Color(0xFF2B2F73), size: 18),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 14,
            ),
          ),
        ),
      ],
    );
  }

  void _scheduleNextPopup() {
    // Reset timer to show again after some time
    Future.delayed(const Duration(minutes: 5), () {
      _popupShown = false;
    });
  }

  void _cancelAllPopups() {
    _popupShown = true;
    // You could also persist this preference using SharedPreferences
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NotificationListener<ScrollNotification>(
        onNotification: (scrollInfo) {
          _startLoginCheckTimer();
          return false;
        },
        child: Scaffold(
          body: Center(
            child: tabItems[_selectedIndex],
          ),
          bottomNavigationBar: Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF2B2F73), Color(0xFF4A4F9C)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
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
              selectedLabelStyle: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
              unselectedLabelStyle: const TextStyle(fontSize: 10),
              currentIndex: _selectedIndex,
              onTap: _onItemTapped,
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.home_outlined),
                  activeIcon: Icon(Icons.home_filled, size: 24),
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
        ),
      ),
    );
  }
}