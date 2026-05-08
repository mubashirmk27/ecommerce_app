import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/widgets/color.dart';

class BlogDetailsscreen extends StatefulWidget {
  const BlogDetailsscreen({super.key});

  @override
  State<BlogDetailsscreen> createState() => _BlogDetailsscreenState();
}

class _BlogDetailsscreenState extends State<BlogDetailsscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
       appBar: AppBar(
        // backgroundColor: kcolor, 
        title: const Text(
          "blogs",
          style: TextStyle(
            color: Colors.black,

           
          ),
        ),
        centerTitle: true,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: const Icon(Icons.arrow_back,),
        ),
      ),

    );
  }
}