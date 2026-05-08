import 'package:flutter/material.dart';

class SitecardDetails extends StatefulWidget {
  const SitecardDetails({super.key});

  @override
  State<SitecardDetails> createState() => _SitecardDetailsState();
}

class _SitecardDetailsState extends State<SitecardDetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       backgroundColor: Colors.grey.shade100,
       appBar: AppBar(
        // backgroundColor: kcolor, 
        title: const Text(
          "site card detail",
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