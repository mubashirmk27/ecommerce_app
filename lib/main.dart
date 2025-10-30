import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/screen/build_homemenuwidget.dart';
import 'package:flutter_ecommerce_app/screen/loginpage.dart';
import 'package:flutter_ecommerce_app/sevices/carthive.dart';
import 'package:flutter_ecommerce_app/sevices/cartsevice.dart';
import 'package:flutter_ecommerce_app/sevices/whislist%20provider.dart';
import 'package:flutter_ecommerce_app/token.dart';

import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:provider/provider.dart'; // ✅ Needed for MultiProvider

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive
  await Hive.initFlutter();
  Hive.registerAdapter(CartItemAdapter());

  // Initialize CartService
  await CartService.init();

  runApp(
    MultiProvider(
      providers: [
 
        ChangeNotifierProvider(create: (context) => WishlistProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      home: BuildHomeMenu(),
      debugShowCheckedModeBanner: false,
    );
  }
}
