import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/Home_page.dart';
import 'package:flutter_ecommerce_app/build_homemenuwidget.dart';

void main() {
  runApp(const MyApp());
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
