import 'dart:convert';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/category.dart';
import 'package:flutter_ecommerce_app/services%20carousal.dart/unsplashmodel.dart';
import 'package:flutter_ecommerce_app/services%20carousal.dart/unsplashservice.dart';
import 'utils/utils.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  
  // final List<Widget> _pages = [
    
  //    whishlistScreen (),
  //    AlertspageScreen (),
  //   ProfileScreen(),

  // ];


  int _currentCarouselIndex=0;
List<Map<String, dynamic>> cosmetic = [
  {
    'name': 'Fit Me Foundation',
  },
  {
    'name': 'Eyeconic Kajal',
  },
  {
    'name': 'Matte Lipstick',
  },
];



List<Map<String, dynamic>> gradientnew = [
  {
    'image': 'asset/images/sp1.jpg.png',
    'gradientnew':  [
            const Color.fromARGB(221, 98, 177, 193),
            Color(0xFF2B2F73),
          ],
  },
   {
    'image': 'asset/images/sp2.jpg.png',
    'gradientnew': [const Color.fromARGB(255, 83, 51, 65) , Colors.white],
  },
   {
    'image': 'asset/images/sp3.jpg.png',
    'gradientnew': [Colors.purpleAccent.shade200, const Color.fromARGB(255, 132, 233, 246)],
  }

];
List<Map<String, dynamic>> gradientItems = [
  {
    'image': 'asset/images/grade1.jpg.png',
    'gradient': [Colors.purple, Colors.purple.shade100],
    'offer': '70% off',
    'name':'T-Shirt Half',
    'oldprice': '₹499.00',
    'price': '₹249.00',
  },
  {
    'image': 'asset/images/gred2.jpg.png',
    'gradient': [Colors.orange, Colors.orange.shade100],
     'offer': '50% off',
     'name':'Shirt Fullsleeve',
      'oldprice': '₹699.00',
      'price': '₹399.00',
  },
  {
    'image': 'asset/images/grade3.jpg.png',
    'gradient': [Colors.blue.shade100, Colors.blue],
     'offer': '80% off',
     'name':'T-Shirt Half',
        'oldprice': '₹399.00',
        'price': '₹149.00',
  },
  {
    'image': 'asset/images/grade4.jpg.png',
    'gradient': [Colors.green.shade100, Colors.green],
     'offer': '40% off',
      'name':'Shirt Fullsleeve',
         'oldprice': '₹499.00',
         'price': '₹279.00',
  },
   {
    'image': 'asset/images/grade5.jpg.png',
    'gradient': [Colors.brown, Colors.purple.shade100],
     'offer': '60% off',
       'name':'Shirt Fullsleeve',
          'oldprice': '₹599.00',
          'price': '₹379.00',
  },
  {
    'image': 'asset/images/grade6.jpg.png',
    'gradient': [Colors.red, Colors.orange.shade100],
     'offer': '50% off',
      'name':'Shirt Fullsleeve',
         'oldprice': '₹699.00',
         'price': '₹399.00',
  },
  {
    'image': 'asset/images/grade7.jpg.png',
    'gradient': [Colors.yellowAccent.shade100, Colors.white],
     'offer': '30% off',
     'name':'T-Shirt Half',
        'oldprice': '₹499.00',
        'price': '₹349.00',
  },
  {
    'image': 'asset/images/grade8.jpg.png',
    'gradient': [Colors.blueGrey.shade500, Colors.white],
     'offer': '80% off',
      'name':'Shirt Fullsleeve',
         'oldprice': '₹399.00',
         'price': '₹149.00',
  },
  {
    'image': 'asset/images/grade9.jpg.png',
    'gradient': [Colors.deepPurple.shade500, Colors.white],
     'offer': '30% off',
      'name':'T-Shirt Half',
         'oldprice': '₹799.00',
         'price': '₹549.00',
  },
  {
    'image': 'asset/images/grade10.jpg.png',
    'gradient': [Colors.pink.shade500, Colors.white],
     'offer': '50% off',
       'name':'Shirt Fullsleeve',
          'oldprice': '₹999.00',
          'price': '₹499.00',
  },
];



List<Map<String, dynamic>> books = [
  {
    'image': 'asset/images/olive1.jpg.png',
    'offer': '70% off',
    'name':'TED TALKS',
    'oldprice': '₹399.00',
    'price': '₹249.00',
  },
  {
    'image': 'asset/images/olive2.jpg.png',
     'offer': '50% off',
     'name':'Shirt Fullsleeve',
      'oldprice': '₹699.00',
      'price': '₹399.00',
  },
  {
    'image': 'asset/images/olive3.jpg.png',
   
     'offer': '80% off',
     'name':'T-Shirt Half',
        'oldprice': '₹399.00',
        'price': '₹149.00',
  },
  {
    'image': 'asset/images/olive4.jpg.png',
   
     'offer': '40% off',
      'name':'Shirt Fullsleeve',
         'oldprice': '₹499.00',
         'price': '₹279.00',
  },
   {
    'image': 'asset/images/olive5.jpg.png',

     'offer': '60% off',
       'name':'Shirt Fullsleeve',
          'oldprice': '₹599.00',
          'price': '₹379.00',
  },
  {
    'image': 'asset/images/olive6.jpg.png',
    
     'offer': '50% off',
      'name':'Shirt Fullsleeve',
         'oldprice': '₹699.00',
         'price': '₹399.00',
  },
  {
    'image': 'asset/images/olive7.jpg.png',
 
     'offer': '30% off',
     'name':'T-Shirt Half',
        'oldprice': '₹499.00',
        'price': '₹349.00',
  },
  {
    'image': 'asset/images/olive9.jpg.png',

     'offer': '80% off',
      'name':'Shirt Fullsleeve',
         'oldprice': '₹399.00',
         'price': '₹149.00',
  },
  {
    'image': 'asset/images/olive10.jpg.png',
  
     'offer': '30% off',
      'name':'T-Shirt Half',
         'oldprice': '₹799.00',
         'price': '₹549.00',
  },
  {
    'image': 'asset/images/olive1.jpg.png',
     'offer': '50% off',
       'name':'Shirt Fullsleeve',
          'oldprice': '₹999.00',
          'price': '₹499.00',
  },
];



  List<Map<String, String>> products = [
    {'image': 'asset/images/black-book-cover.png', 'name': 'Books'},
    {'image': 'asset/images/craft-removebg-preview.png', 'name': 'Handcraft'},
    {'image': 'asset/images/portrait-teenagers-looking-serious-showing-peace-sign_23-2149334597-removebg-preview.png', 'name': 'Kids wear'},
    {'image': 'asset/images/young-girl-making-diy-crafts-upcycle-project_23-2149391044-removebg-preview.png', 'name': 'Kids Accessories'},
    {'image': 'asset/images/man-preparing-food-home_1048944-2736548-removebg-preview.png', 'name': 'Food Products'},
    {'image': 'asset/images/latino-hair-salon-owner-taking-care-client_23-2150286073-removebg-preview.png', 'name': 'Beauty and Grooming'},
    {'image': 'asset/images/handsome-young-sportsman-near-table-with-sport-nutrition_171337-15313-removebg-preview.png', 'name': 'Supplements'},
  ];
 List<String> imge = [
  'asset/images/images__1_-removebg-preview.png',
  'asset/images/imge2.jpg.png',
  'asset/images/img3.jpg.png',
  'asset/images/img1.jpg (2).png',
];

List<Map<String, dynamic>> items = [
  {'color': Colors.lightBlue.shade100, 'label': 'ENGLISH\nCLASSIC','image':'asset/images/classic.jpg.jpeg'},
  {'color': Colors.purple.shade100, 'label': 'COMPLITE\nSTORIES','image':'asset/images/complte.jpeg'},
  {'color': Colors.orange.shade100, 'label': 'WAR\nLITERATURE','image':'asset/images/War and Peace.jpeg'},
  {'color': Colors.green.shade100, 'label': 'SCIENCE\nFICTION','image':'asset/images/science fiction.jpeg'},
];
List<Map<String, dynamic>> saic = [
  {
    'image': 'asset/images/saico1.jpg.png',
    'gradient': [Colors.purple, Colors.purple.shade100],
    'offer': '70% off',
    'name':'T-Shirt Half',
    'oldprice': '₹499.00',
    'price': '₹249.00',
  },
  {
    'image': 'asset/images/saico2.jpg.png',
    'gradient': [Colors.orange, Colors.orange.shade100],
     'offer': '50% off',
     'name':'Shirt Fullsleeve',
      'oldprice': '₹699.00',
      'price': '₹399.00',
  },
  {
    'image': 'asset/images/saico3.jpg.png',
    'gradient': [Colors.blue.shade100, Colors.blue],
     'offer': '80% off',
     'name':'T-Shirt Half',
        'oldprice': '₹399.00',
        'price': '₹149.00',
  },
  {
    'image': 'asset/images/saico4.jpg.png',
    'gradient': [Colors.green.shade100, Colors.green],
     'offer': '40% off',
      'name':'Shirt Fullsleeve',
         'oldprice': '₹499.00',
         'price': '₹279.00',
  },
   {
    'image': 'asset/images/saico5.jpg.png',
    'gradient': [Colors.brown, Colors.purple.shade100],
     'offer': '60% off',
       'name':'Shirt Fullsleeve',
          'oldprice': '₹599.00',
          'price': '₹379.00',
  },
  {
    'image': 'asset/images/saico6.jpg.png',
    'gradient': [Colors.red, Colors.orange.shade100],
     'offer': '50% off',
      'name':'Shirt Fullsleeve',
         'oldprice': '₹699.00',
         'price': '₹399.00',
  },
  {
    'image': 'asset/images/saico7.jpg.png',
    'gradient': [Colors.yellowAccent.shade100, Colors.white],
     'offer': '30% off',
     'name':'T-Shirt Half',
        'oldprice': '₹499.00',
        'price': '₹349.00',
  },
  {
    'image': 'asset/images/saico8.jpg.png',
    'gradient': [Colors.blueGrey.shade500, Colors.white],
     'offer': '80% off',
      'name':'Shirt Fullsleeve',
         'oldprice': '₹399.00',
         'price': '₹149.00',
  },
   {
    'image': 'asset/images/saico3.jpg.png',
    'gradient': [Colors.blue.shade100, Colors.blue],
     'offer': '80% off',
     'name':'T-Shirt Half',
        'oldprice': '₹399.00',
        'price': '₹149.00',
  },
  {
    'image': 'asset/images/saico4.jpg.png',
    'gradient': [Colors.green.shade100, Colors.green],
     'offer': '40% off',
      'name':'Shirt Fullsleeve',
         'oldprice': '₹499.00',
         'price': '₹279.00',
  },
];


final TextEditingController _searchController = TextEditingController();

  
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
  automaticallyImplyLeading: false, // Optional: hides default back button
  toolbarHeight: 80, // ✅ Increase height here
  backgroundColor: Colors.transparent,
  elevation: 0,
  flexibleSpace: Container(
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [Color(0xFF2B2F73), Color(0xFF2B2F73)],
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
            Container(
              height: 50,
              width: 130,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('asset/images/y.jpg'),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // Location Info
           // Location Info
Expanded(
  child: InkWell(
    onTap: () {},
    borderRadius: BorderRadius.circular(12),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.end, // ✅ Align to right
      children: [
        Icon(Icons.location_on, color: Colors.white, size: 20),
        SizedBox(width: 4),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Delivery to',
              style: TextStyle(color: Colors.white70, fontSize: 10),
            ),
            Text(
              '679303',
              style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
            ),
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

        resizeToAvoidBottomInset: true,
        backgroundColor: Colors.grey[100],
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 5), 
            child: Column(
              children: [
               
            
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 8,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.search, color: Color(0xFF2B2F73)),
                        suffixIcon: _searchController.text.isNotEmpty
                            ? IconButton(
                                icon: Icon(Icons.clear, color: Colors.grey),
                                onPressed: () => _searchController.clear(),
                              )
                            : null,
                        hintText: 'What are you looking for?',
                        hintStyle: TextStyle(color: Color(0xFF2B2F73).withAlpha((0.6 * 255).toInt())),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Color(0xFF2B2F73), width: 1.5),
                        ),
                        contentPadding: EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                      ),
                      style: TextStyle(color: Colors.black),
                      cursorColor: Color(0xFF2B2F73),
                    ),
                  ),
                ),
            
             
            SizedBox(
              height: 140, 
              child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 16),
            itemCount: products.length,
            itemBuilder: (context, index) {
              return SizedBox(
                      width: 74, // Fixed width for consistent spacing
                      child: Padding(
                        padding: const EdgeInsets.only(right: 5.0),
                        child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Circular Category Container
              Container(
                height: 75,
                width: 70,
                margin: EdgeInsets.only(bottom: 7),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.amber.shade300, Colors.orange],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
               borderRadius: BorderRadiusDirectional.only(
              topEnd: Radius.circular(20),
              bottomStart: Radius.circular(20),
              topStart: Radius.circular(50),
              bottomEnd: Radius.circular(50),
            ),
            boxShadow: [
              BoxShadow(
            color: Colors.black.withAlpha((0.3 * 255).toInt()),
            blurRadius: 8,
            offset: Offset(0, 2),
              ),
            ]
            
                ),
                
                child: 
                Padding(
                  padding: const EdgeInsets.only(bottom: 10.0),
                  child: ClipOval(
                    child: GestureDetector(onTap: (){
                   Navigator.push(context, MaterialPageRoute(builder: (context)=>CategoryProductScreen(
                    categoryName: products[index]['name']?? '',
                   )));
                    },
                      child: Container(
                      
                      
                                     
                       
                        decoration: BoxDecoration(
                          
                          image: DecorationImage(image: AssetImage(products[index]['image'] ?? ''))
                        
                        ),
                      ),
                    ),
                  ),
                )
              ),
                         
              Container(
                height: 34, 
                
                child: Text(
                  products[index]['name']!,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF2B2F73),
                    height: 1.2, // Line height
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
                        ),
                      ),
              );
            },
            separatorBuilder: (context, index) => SizedBox(width: 12),
              ),
            ),
                SizedBox(height: 1),
                
               Padding(
  padding: const EdgeInsets.all(8.0), // Outer padding for the full slider area
  child: FutureBuilder<List<SlideModel>>(
    future: SlideService.fetchSlides(),
    builder: (context, snapshot) {
      if (snapshot.connectionState == ConnectionState.waiting) {
        return const Center(child: CircularProgressIndicator());
      } else if (snapshot.hasError) {
        return Center(child: Text('Error: ${snapshot.error}'));
      } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
        return const Center(child: Text('No slides found'));
      }

      final slides = snapshot.data!;
      return CarouselSlider(
  options: CarouselOptions(
    height: 160, // 🔻 Reduced height
    autoPlay: true,
    enlargeCenterPage: true,
    viewportFraction: 0.95, // 🔺 Increased width (closer to full width)
    onPageChanged: (index, reason) {
      setState(() {
        _currentCarouselIndex = index;
      });
    },
  ),
  items: slides.map((slide) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4.0), // Slight margin between slides
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.black12,
      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.memory(
              base64Decode(slide.base64Image),
              width: double.infinity,
              height: 160, // Match this with CarouselOptions height
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return const Center(child: Text('Image load failed'));
              },
            ),
          ),
          Positioned(
            bottom: 16,
            left: 16,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  slide.title,
                  style: const TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    shadows: [Shadow(blurRadius: 4, color: Colors.black)],
                  ),
                ),
                Text(
                  slide.subTitle,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.white70,
                    shadows: [Shadow(blurRadius: 2, color: Colors.black)],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }).toList(),
);

    },
  ),
)
  ,
            

              
              
                       SizedBox(height: 5),
                       Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(5, (index) {
                        return Padding(
            padding: EdgeInsets.symmetric(horizontal: 2.5),
            child: Container(
              width: 10,
              height: 1,
              decoration: BoxDecoration(
                  color: _currentCarouselIndex == index 
                  ?  Color(0xFF2B2F73)
                  : Colors.black.withOpacity(0.3),
              ),
            ),
                        );
                      }),
              ),
              SizedBox(height: 20,),
              Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
            Container(
              height: 30,
              width: 5,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                   colors: [
               Colors.amber.shade300, Colors.orange // Amber
              ],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            
                )
              ),
            ),
            SizedBox(width: 5,),
            Text('Exclusive Store',style: TextStyle(
              color: Colors.black54,fontWeight: FontWeight.bold
            ),),
               Spacer(),
            Container(
              height: 30,
              width: 75,
              decoration: BoxDecoration(
                   gradient: LinearGradient(
                   colors: [
               Colors.amber.shade300, Colors.orange // Amber
              ],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
                ),
                borderRadius: BorderRadius.circular(10)
            
              ),
              child: Center(
              child: Text('View All',style: TextStyle(
                color:Color(0xFF2B2F73),
              ),),
              ),
            ),
                        ],
                      ),
                        
                      ),
                      
              
              SizedBox(height: 5,),
            Row(
              children: [
            Expanded(
              child: SizedBox(
                      height: 100,
                      child: ListView.separated(
                        
                        physics: ScrollPhysics(),
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
            return Container(
              height: 150,
              width: 100,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8), 
              ),
              child: Container(
                height: 70,
                width: 70,
                child: Center(
                  child: Image(image: AssetImage(imge[index])),
                ),
              ),
            );
                        }, 
                        separatorBuilder: (context, index) {
            return SizedBox(width: 5);
                        }, 
                        itemCount: 4,
                        padding: EdgeInsets.symmetric(horizontal: 8), 
                      ),
              ),
            ),
                        
            
              ],
            ),
              SizedBox(height: 10,),
              Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
            Container(
              height: 30,
              width: 5,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                   colors: [
               Colors.amber.shade300, Colors.orange // Amber
              ],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            
                )
              ),
            ),
            SizedBox(width: 5,),
            Text('Boys Fashion',style: TextStyle(
              color: Colors.black54,fontWeight: FontWeight.bold
            ),),
            Spacer(),
            Container(
              height: 30,
              width: 75,
              decoration: BoxDecoration(
                   gradient: LinearGradient(
                   colors: [
               Colors.amber.shade300, Colors.orange // Amber
              ],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
                ),
                borderRadius: BorderRadius.circular(10)
            
              ),
              child: Center(
              child: Text('View All',style: TextStyle(
                color:Color(0xFF2B2F73),
              ),),
              ),
            ),
                        ],
                      ),
              ),
              SizedBox(height: 6,),
              
               
            Padding(
              padding: const EdgeInsets.all(2.0),
              child: Row(
                children: [
              Expanded(
                child: SizedBox(
                        height: 232,
                        child: ListView.separated(
                          
                          physics: ScrollPhysics(),
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) {
              return Container(
                height: 200,
                width: 120,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  color: Colors.white,
                 
                ),
              child: Stack(
             children: [
            Center(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 70.0),
                child: Container(
                            height: 130,
                            width: 100,
                            decoration: BoxDecoration(
                            gradient: LinearGradient(colors: 
                            gradientItems[index]['gradient'],
                               begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            )
                            ),
                           child: (
                         Center(child: 
                           
                        Image(image: AssetImage(gradientItems[index]['image'])),   
                        )
                      ),
                    ),                   
              ),
            ),
            Positioned(
              left: 12,
              bottom: 65,
              child: 
              Text(gradientItems[index]['offer'],style: TextStyle(fontSize: 10,color: Colors.green,fontWeight: FontWeight.bold),)      
            ),
             Positioned(
              left: 15,
              bottom: 45,
              child: 
              Text(gradientItems[index]['name'],style: TextStyle(fontSize: 10,color: Colors.black,fontWeight: FontWeight.bold),)      
            ),
            
              Positioned(
              left: 15,
              bottom: 20,
              child: 
              Text(gradientItems[index]['oldprice'],  style: TextStyle(fontSize: 10,color: Colors.black54,
              decoration: TextDecoration.lineThrough
              ),),      
            ),
             Positioned(
              left: 15,
              bottom: 5,
              child: 
              Text(gradientItems[index]['price'],style: TextStyle(fontSize: 12,color: Colors.black,fontWeight: FontWeight.bold),)      
            ),
            
            
                         
              ],
            ),
            
            
            
              );
                          }, 
                          separatorBuilder: (context, index) {
              return SizedBox(width: 5);
                          }, 
                          itemCount: gradientItems.length,
                          padding: EdgeInsets.symmetric(horizontal: 8), 
                        ),
                ),
              ),
                          
              
                ]
              ),
            ),
            SizedBox(height: 9,),
            Padding(
              padding: const EdgeInsets.only(left: 12.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 5.0),
                    child: Text('Sponsored',style: TextStyle(color: Colors.black87,fontWeight: FontWeight.bold,
                    ),),
                  )
                ],
              ),
            ),
            SizedBox(height: 1,),
            Padding(
              padding: const EdgeInsets.all(4.0),
              child: Card(
                child: Container(
                  height: 130,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.black87,
                        Color(0xFF2B2F73),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                 child: Stack(
              children: [
                Positioned(
                  top: 8,
                  right: 3,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10), // Optional rounded corners
                    child: Stack(
                      children: [
                        Container(
            height: 170,
            width: 170,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                  'asset/images/makeup-cosmetics-accessories-shelf-realistic-image_1284-9312-removebg-preview.png',
                ),
                fit: BoxFit.cover,
              ),
            ),
                        ),
            
                      ],
                    ),
                  ),
                ),
                  Positioned(
              top: 30,
              left: 18,
              child: ShaderMask(
                blendMode: BlendMode.srcIn,
                shaderCallback: (bounds) => LinearGradient(
                  colors: [Colors.amber.shade300, Colors.orange],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ).createShader(bounds),
                child: Text(
                  'MAC Cosmetics',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.white, // Required for ShaderMask to show effect
                  ),
                ),
              ),
            ),
              Positioned(
              top: 53,
              left: 18,
              child: Text('MAC–Bold beauty.Unstoppable you..',style: TextStyle(color: Colors.white,fontSize:8),
              )
              ),
               Positioned(
              top: 74,
              left: 29,
              child: Text('Up to 80% off',style: TextStyle(color: Colors.white,fontSize:15,fontWeight: FontWeight.bold),
              )
              ),
              ],
            ),
            
                ),
              ),
            ),
            SizedBox(height: 5),
            SizedBox(
              height: 150, // increased to allow space for image + name
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: gradientnew.length,
                  separatorBuilder: (context, index) => SizedBox(width: 5),
                  itemBuilder: (context, index) {
                    return Column(
                      children: [
                        Container(
            height: 110,
            width: 110,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: gradientnew[index]['gradientnew'],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: Image.asset(
                gradientnew[index]['image'],
                height: 100,
                width: 100,
                fit: BoxFit.contain,
              ),
            ),
                        ),
                        SizedBox(height: 5),
                        Text(
            cosmetic[index]['name'], 
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 11,
            ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
            SizedBox(height: 10,),
                 Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
            Container(
              height: 30,
              width: 5,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                   colors: [
               Colors.amber.shade300, Colors.orange // Amber
              ],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            
                )
              ),
            ),
            SizedBox(width: 5,),
            Text('Books',style: TextStyle(
              color: Colors.black54,fontWeight: FontWeight.bold
            ),),
            Spacer(),
            Container(
              height: 30,
              width: 75,
              decoration: BoxDecoration(
                   gradient: LinearGradient(
                   colors: [
               Colors.amber.shade300, Colors.orange // Amber
              ],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
                ),
                borderRadius: BorderRadius.circular(10)
            
              ),
              child: Center(
              child: Text('View All',style: TextStyle(
                color:Color(0xFF2B2F73),
              ),),
              ),
            ),
                        ],
                      ),
                      
              ),
              SizedBox(height: 10,),
                     
            Padding(
              padding: const EdgeInsets.all(2.0),
              child: Row(
                children: [
              Expanded(
                child: SizedBox(
                        height: 232,
                        child: ListView.separated(
                          
                          physics: ScrollPhysics(),
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) {
              return Container(
                height: 200,
                width: 120,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  color: Colors.white,
                 
                ),
              child: Stack(
             children: [
            Center(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 70.0),
                child: Container(
                            height: 130,
                            width: 100,
                            decoration: BoxDecoration(
                           color: Colors.grey[100],
                            ),
                           child: (
                         Center(child: 
                           
                        Image(image: AssetImage(books[index]['image'])),   
                        )
                      ),
                    ),                   
              ),
            ),
            Positioned(
              left: 12,
              bottom: 65,
              child: 
              Text(books[index]['offer'],style: TextStyle(fontSize: 10,color: Colors.green,fontWeight: FontWeight.bold),)      
            ),
             Positioned(
              left: 15,
              bottom: 45,
              child: 
              Text(books[index]['name'],style: TextStyle(fontSize: 10,color: Colors.black,fontWeight: FontWeight.bold),)      
            ),
            
              Positioned(
              left: 15,
              bottom: 20,
              child: 
              Text(books[index]['oldprice'],  style: TextStyle(fontSize: 10,color: Colors.black54,
              decoration: TextDecoration.lineThrough
              ),),      
            ),
             Positioned(
              left: 15,
              bottom: 5,
              child: 
              Text(books[index]['price'],style: TextStyle(fontSize: 12,color: Colors.black,fontWeight: FontWeight.bold),)      
            ),
            
            
                         
              ],
            ),
            
            
            
              );
                          }, 
                          separatorBuilder: (context, index) {
              return SizedBox(width: 5);
                          }, 
                          itemCount: gradientItems.length,
                          padding: EdgeInsets.symmetric(horizontal: 8), 
                        ),
                ),
              ),
                          
              
                ]
              ),
            ),
            SizedBox(height: 10,),
            SizedBox(height: 250,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: GridView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: 4, 
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, 
                    mainAxisSpacing: 0.1, 
                    crossAxisSpacing: 0.1, 
                    childAspectRatio: 1.5, 
                  ),
                  itemBuilder: (context, index) {
                    return Stack(children: [
                       Container(
                          width: double.infinity,
                          height: screenHeight(context, dividedBy:2.5),
                        decoration: BoxDecoration(
                          color: items[index]['color'],
                        
                        
                        ),
                        child: Column(
                          
                        )
                      ),
                      Positioned(
                        top: 40,
                        left: 10,
                        child: Text(items[index]['label'],style: TextStyle(fontWeight: FontWeight.bold),)),
                        Positioned(
                          top: 20,
                          right: 5,
                          child:Image(image: AssetImage(items[index]['image']),height: 80,width: 70,) )
                    ]
                    );
                  },
                ),
              ),
            ),
            SizedBox(height: 10,),
            Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
            Container(
              height: 30,
              width: 5,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                   colors: [
               Colors.amber.shade300, Colors.orange // Amber
              ],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            
                )
              ),
            ),
            SizedBox(width: 5,),
            Text('Saico Oils and Others',style: TextStyle(
              color: Colors.black54,fontWeight: FontWeight.bold
            ),),
            Spacer(),
            Container(
              height: 30,
              width: 75,
              decoration: BoxDecoration(
                   gradient: LinearGradient(
                   colors: [
               Colors.amber.shade300, Colors.orange // Amber
              ],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
                ),
                borderRadius: BorderRadius.circular(10)
            
              ),
              child: Center(
              child: Text('View All',style: TextStyle(
                color:Color(0xFF2B2F73),
              ),),
              ),
            ),
                        ],
                      ),
              ),
              SizedBox(height: 10,),
                Padding(
              padding: const EdgeInsets.all(2.0),
              child: Row(
                children: [
              Expanded(
                child: SizedBox(
                        height: 232,
                        child: ListView.separated(
                          
                          physics: ScrollPhysics(),
                           scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) {
              return Container(
                height: 200,
                width: 120,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  color: Colors.white,
                 
                ),
              child: Stack(
             children: [
            Center(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 70.0),
                child: Container(
                            height: 130,
                            width: 100,
                            decoration: BoxDecoration(
                           color: Colors.grey[100],
                            ),
                           child: (
                         Center(child: 
                           
                        Image(image: AssetImage(saic[index]['image'])),   
                        )
                      ),
                    ),                   
              ),
            ),
            Positioned(
              left: 12,
              bottom: 65,
              child: 
              Text(saic[index]['offer'],style: TextStyle(fontSize: 10,color: Colors.green,fontWeight: FontWeight.bold),)      
            ),
             Positioned(
              left: 15,
              bottom: 45,
              child: 
              Text(saic[index]['name'],style: TextStyle(fontSize: 10,color: Colors.black,fontWeight: FontWeight.bold),)      
            ),
            
              Positioned(
              left: 15,
              bottom: 20,
              child: 
              Text(saic[index]['oldprice'],  style: TextStyle(fontSize: 10,color: Colors.black54,
              decoration: TextDecoration.lineThrough
              ),),      
            ),
             Positioned(
              left: 15,
              bottom: 5,
              child: 
              Text(saic[index]['price'],style: TextStyle(fontSize: 12,color: Colors.black,fontWeight: FontWeight.bold),)      
            ),
            
            
                         
                        ],
            ),
            
            
            
              );
                          }, 
                          separatorBuilder: (context, index) {
              return SizedBox(width: 5);
                          }, 
                          itemCount: gradientItems.length,
                          padding: EdgeInsets.symmetric(horizontal: 8), 
                        ),
                ),
              ),
                          
              
                ]
              ),
            ),
            
            
              
            ],
              )
          ),
        ),
        
        /* bottomNavigationBar: Container(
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
                label: 'Alerts',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_outline),
                activeIcon: Icon(Icons.person, size: 24),
                label: 'Profile',
              ),
            ],
          ),
          
        ),*/
      )
    );
  }
}


