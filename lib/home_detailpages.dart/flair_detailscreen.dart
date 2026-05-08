import 'package:flutter/material.dart';

class FlairDetailscreen extends StatefulWidget {
  const FlairDetailscreen({super.key});

  @override
  State<FlairDetailscreen> createState() => _FlairDetailscreenState();
}

class _FlairDetailscreenState extends State<FlairDetailscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
       appBar: AppBar(
        // backgroundColor: kcolor, 
        title: const Text(
          "flair detail",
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