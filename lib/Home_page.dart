import 'dart:convert';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/about/models/blogapimodel.dart';
import 'package:flutter_ecommerce_app/about/models/site_feedback%20model.dart';
import 'package:flutter_ecommerce_app/screen/cartscreen.dart';
import 'package:flutter_ecommerce_app/screen/product_view_all.dart';

import 'package:flutter_ecommerce_app/screen/productunit%20detailscreen.dart';
import 'package:flutter_ecommerce_app/screen/videopalyer.dart';
import 'package:flutter_ecommerce_app/secrets.dart';
import 'package:flutter_ecommerce_app/sevices/blogview%20api.dart';


import 'package:flutter_ecommerce_app/screen/category.dart';
import 'package:flutter_ecommerce_app/sevices/cartsevice.dart';
import 'package:flutter_ecommerce_app/sevices/comboproductapi.dart';
import 'package:flutter_ecommerce_app/sevices/flairviewapi.dart';


import 'package:flutter_ecommerce_app/about/models/compproductmodel.dart';
import 'package:flutter_ecommerce_app/about/models/flair%20view%20apimodel.dart';

import 'package:flutter_ecommerce_app/about/models/unsplashmodel.dart';
import 'package:flutter_ecommerce_app/sevices/site_feedback%20api.dart';

import 'package:flutter_ecommerce_app/sevices/unsplashservice.dart';
import 'package:flutter_ecommerce_app/sevices/sitecard_api.dart';

import 'package:flutter_ecommerce_app/about/models/sitecard_modelapi.dart';
import 'package:flutter_ecommerce_app/sevices/social_mediaview_api.dart';
import 'package:flutter_ecommerce_app/about/models/socialmedia_model.dart';
import 'package:flutter_ecommerce_app/sevices/trending_api.dart';

import 'package:flutter_ecommerce_app/about/models/trending_modelapi.dart';
import 'package:flutter_ecommerce_app/sevices/videobannerapi.dart';
import 'package:flutter_ecommerce_app/about/models/videobannermodel.dart';
import 'package:flutter_ecommerce_app/sevices/productunit_api.dart';
import 'package:flutter_ecommerce_app/about/models/product_model.dart';
import 'package:flutter_ecommerce_app/screen/wishlist_screen.dart';
import 'package:flutter_ecommerce_app/sevices/whislist%20provider.dart';
import 'package:flutter_ecommerce_app/token.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';


class Homepage extends StatefulWidget {
  const Homepage({super.key});
   

  @override
  State<Homepage> createState() => _HomepageState();
}


class _HomepageState extends State<Homepage> {

    int _cartItemCount = 0;
    int _currentCarouselIndex=0;
  final String token = tkn;
  late Future<List<Product>> _productFuture;
  late Future<List<SlideModel>> _slideFuture;
//  final String token2="eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ0b2tlbl90eXBlIjoiYWNjZXNzIiwiZXhwIjoxNzU0OTgyMzI2LCJpYXQiOjE3NTQ4OTU5MjYsImp0aSI6ImYyNzI3MWRhOWQxMzQxNWFiMGE2YjBiZWUxZmQ0NGE2IiwidXNlcl9pZCI6IjgifQ.1bjkRV5NqSCdZEpR_dDzKaD_hvBwkSR8NzdmfhPw0RQ";
  late Future<List<SocialMediaIcon>> _socialIconsFuture;
//  final String token3 = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ0b2tlbl90eXBlIjoiYWNjZXNzIiwiZXhwIjoxNzU0OTgyMzI2LCJpYXQiOjE3NTQ4OTU5MjYsImp0aSI6ImYyNzI3MWRhOWQxMzQxNWFiMGE2YjBiZWUxZmQ0NGE2IiwidXNlcl9pZCI6IjgifQ.1bjkRV5NqSCdZEpR_dDzKaD_hvBwkSR8NzdmfhPw0RQ"; 
  late Future<List<SiteFeedbackService>> _siteFeedbackFuture;
 // final String token4 = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ0b2tlbl90eXBlIjoiYWNjZXNzIiwiZXhwIjoxNzU0OTgyMzI2LCJpYXQiOjE3NTQ4OTU5MjYsImp0aSI6ImYyNzI3MWRhOWQxMzQxNWFiMGE2YjBiZWUxZmQ0NGE2IiwidXNlcl9pZCI6IjgifQ.1bjkRV5NqSCdZEpR_dDzKaD_hvBwkSR8NzdmfhPw0RQ";
   late Future<List<TrendingTag>> _trendingsiteFuture;
  //final String token5 = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ0b2tlbl90eXBlIjoiYWNjZXNzIiwiZXhwIjoxNzU0OTcyNDYyLCJpYXQiOjE3NTQ4ODYwNjIsImp0aSI6IjlhNWE5ZTRhZjllODQ4ZjZiOGM0NWNhMjQ4NThlYWNmIiwidXNlcl9pZCI6IjExIn0.UI0dPSfCOJTTwmvH1AReBA2G_MvATy17blWOKmxJLck";  
    late Future<List<EmbeddedVideo>> _embaddedVideofuture; 
    late Future<List<ComboDetail>> _comboproductfuture;
    late Future<List< FlairModel>>_flairviewfuture;
    late Future<List<Blog>>_blogfuture;
     late Future<List<SiteFeedback>> _feedbackFuture;
    late Future<List<SiteCard>>_siteCardFuture;
    

@override
void initState() {
  super.initState();
   _loadCartCount();
  
   _slideFuture = SlideService().fetchSlides(token);
  _socialIconsFuture = SocialMediaService.fetchsocilmedia(token);
   _trendingsiteFuture=TrendingTagService.fetchTags(token);
   _embaddedVideofuture= VideobannerService.fetchVideobanner(token);
   _comboproductfuture=ComboproductService.fetchComboproduct(token);
   _flairviewfuture=FlairviewapiService.fetchFlairview(token);
   _blogfuture=BlogviewapiServices.fetchBlogs(token);
   _productFuture=ProductUnitServices.fetchProductUnit(token);
   _feedbackFuture = SiteFeedbackService.fetchSiteFeedbacks(token);
   _siteCardFuture= SiteCardService.fetchSiteCards(token);
 }


 void _loadCartCount() {
    setState(() {
      _cartItemCount = CartService. gettotalCartItemCount();
    });
  }

  
  
   Set<int> selectedIndices = {};
     Set<int> selectedIndice = {};
      Set<int> selectedIndic = {};

  
  // final List<Widget> _pages = [
    
  //    whishlistScreen (),
  //    AlertspageScreen (),
  //   ProfileScreen(),

  // ];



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



  List<Map<String, String>> product = [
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
  {'color': Color.fromRGBO(209, 243, 249, 1), 'label': 'ENGLISH\nCLASSIC','image':'asset/images/classic.jpg.jpeg'},
  {'color': Colors.orange.shade50, 'label': 'COMPLITE\nSTORIES','image':'asset/images/complte.jpeg'},
  {'color': Colors.orange.shade50, 'label': 'WAR\nLITERATURE','image':'asset/images/War and Peace.jpeg'},
  {'color': Colors.green.shade50, 'label': 'SCIENCE\nFICTION','image':'asset/images/science fiction.jpeg'},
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
  height: MediaQuery.of(context).size.height * 0.07, // ~7% of screen height
  width: MediaQuery.of(context).size.width * 0.35,   // ~35% of screen width
  decoration: BoxDecoration(
    image: DecorationImage(
      image: AssetImage('asset/images/y.jpg'),
      fit: BoxFit.cover,
    ),
  ),
),


            // Location Info
           // Location Info
// In your AppBar section, replace the location info widget with this:
Expanded(
  child: InkWell(
    onTap: () {},
    borderRadius: BorderRadius.circular(12),
    child: Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.center,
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
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  ),
),
    SizedBox(width: 4,),
 
     Stack(
      children: [
        IconButton(
          icon: Icon(Icons.shopping_cart, color: Colors.white, size: 23),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => CartScreen()),
            ).then((_) {
              // Refresh cart count when returning from CartScreen
              _loadCartCount();
            });
          },
        ),
        if (_cartItemCount > 0)
          Positioned(
            right: 8,
            top: 8,
            child: Container(
              padding: EdgeInsets.all(2),
              decoration: BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
              constraints: BoxConstraints(
                minWidth: 16,
                minHeight: 16,
              ),
              child: Text(
                '$_cartItemCount',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
      ],
      
    )
  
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
            itemCount: product.length,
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
  height: MediaQuery.of(context).size.height * 0.09, // ~9% of screen height
  width: MediaQuery.of(context).size.width * 0.18,   // ~18% of screen width
               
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
                    categoryName: product[index]['name']?? '',
                   )));
                    },
                      child: Container(
                      
                      
                                     
                       
                        decoration: BoxDecoration(
                          
                          image: DecorationImage(image: AssetImage(product[index]['image'] ?? ''))
                        
                        ),
                      ),
                    ),
                  ),
                )
              ),
                         
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.042,

                
                child: Text(
                  product[index]['name']!,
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
            
            Padding(
  padding: const EdgeInsets.all(8.0), // Outer padding for the full slider area
  child: FutureBuilder<List<SlideModel>>(
      future: _slideFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text('No slides found'));
        }
  
        final slides = snapshot.data!;
  
        return Column(
          children: [
            CarouselSlider(
              options: CarouselOptions(
                height: 160,
                autoPlay: true,
                enlargeCenterPage: true,
                viewportFraction: 0.95,
                onPageChanged: (index, reason) {
                  setState(() {
                    _currentCarouselIndex = index;
                  });
                },
              ),
              items: slides.map((slide) {
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: Colors.black12,
                  ),
                  child: Stack(
                    children: [
                    ClipRRect(
  borderRadius: BorderRadius.circular(16),
  child: (slide.base64Image.isNotEmpty)
      ? (() {
          try {
            return Image.memory(
              base64Decode(slide.base64Image),
              width: double.infinity,
              height: MediaQuery.of(context).size.height * 0.20,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                print('❌ Base64 image failed: $error');
                return const Center(child: Text('Image load failed'));
              },
            );
          } catch (e) {
            print('❌ Invalid Base64: $e');
            return const Center(child: Text('Invalid base64 image'));
          }
        })()
      : (slide.fileLink.isNotEmpty)
          ? Image.network(
              slide.fileLink.startsWith("http")
                  ? slide.fileLink
                  : "$image_URL${slide.fileLink}",
              width: double.infinity,
              height: MediaQuery.of(context).size.height * 0.20,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                print('❌ Network image failed: $error');
                return const Center(child: Text('Image load failed'));
              },
            )
          : const Center(child: Text("No image available")),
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
            ),
            const SizedBox(height: 5),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(slides.length, (index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2.5),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: _currentCarouselIndex == index ? 16 : 8,
                    height: 2,
                    decoration: BoxDecoration(
                      color: _currentCarouselIndex == index
                          ? const Color(0xFF2B2F73)
                          : Colors.black.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                );
              }),
            ),
          ],
        );
      },
    ),
            ),
              SizedBox(height: 20,),

// Replace all your section header patterns with this consistent approach:
Padding(
  padding: const EdgeInsets.all(8.0),
  child: Row(
    children: [
      Container(
        height: 24,
        width: 4,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.amber.shade300, Colors.orange],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
        ),
      ),
      SizedBox(width: 8),
      Text(
        'Exclusive Store', // Replace with actual title
        style: TextStyle(
          color: Colors.black54,
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
      Spacer(),
      Container(
        height: 30,
        width: 75,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.amber.shade300, Colors.orange],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Text(
            'View All',
            style: TextStyle(
              color: Color(0xFF2B2F73),
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    ],
  ),
),

                      

SizedBox(height: 5),
FutureBuilder<List<Blog>>(
  future: _blogfuture,
  builder: (context, snapshot) {
    if (snapshot.connectionState == ConnectionState.waiting) {
      return const Center(child: CircularProgressIndicator());
    } else if (snapshot.hasError) {
      return Center(child: Text("Error: ${snapshot.error}"));
    } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
      return const Center(child: Text("No blogs available"));
    }

    final blogs = snapshot.data!;
    final baseUrl = BASE_URL;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
        ),
        child: ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 1,
          itemBuilder: (context, index) {
            final blog = blogs[index];
            final imageUrl = (blog.imageBanner != null && blog.imageBanner!.isNotEmpty)
                ? "$baseUrl${blog.imageBanner}"
                : (blog.image1 != null && blog.image1!.isNotEmpty)
                    ? "$image_URL${blog.image1}"
                    : 'https://via.placeholder.com/600x200/CCCCCC/808080?text=No+Image';

                   final videoUrl = (blog.videoUrl != null && blog.videoUrl!.isNotEmpty)
        ? "$image_URL${blog.videoUrl}"
        : null;
    print("🎥 Final video URL: ${image_URL}${blog.videoUrl!}");

            return InkWell(
              
             
          
              child: Card(
                color: Colors.white,
                margin: const EdgeInsets.only(bottom: 16),
                elevation: 1,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    //Image
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(12),bottom: Radius.circular(12)),
                      child: Image.network(
                        imageUrl,
                        height: 180,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, progress) {
                          if (progress == null) return child;
                          return Container(
                            height: 180,
                            color: Colors.white,
                            child: const Center(
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                          );
                        },
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            height: 180,
                            color: Colors.white,
                            child: const Center(
                            child: Icon(Icons.broken_image, color: Colors.grey),
                            ),
                          );
                        },
                      ),
                    ),
                    SizedBox(height: 10,),
                    

                    // --- VIDEO CONTAINER (NEW) ---
                   EmbeddedVideoPlayer(
  videoUrl: "${image_URL}${blog.videoUrl!}",
  
),

                    // --- Content ---
                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            blog.head,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: Color(0xFF1A237E),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            blog.subHead,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.thumb_up_alt_rounded,
                                      color: Color(0xFF00B0FF), size: 16),
                                  const SizedBox(width: 4),
                                  Text(
                                    "${blog.like}",
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF00B0FF),
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                              Flexible(
                                child: Chip(
                                  label: Text(
                                    blog.paragraph2,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF388E3C),
                                    ),
                                  ),
                                  backgroundColor: const Color(0xFFE8F5E9),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 0,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  },
),

    

   SizedBox(height: 5),
     
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
              Expanded(
                child: SizedBox(
                        height: 100,
                        child: ListView.separated(
                          
                          physics: ScrollPhysics(),
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) {
              return Container(
               height: MediaQuery.of(context).size.height * 0.1875, // 150 / 800 ≈ 18.75%
               width: MediaQuery.of(context).size.width * 0.2667,   // 100 / 375 ≈ 26.67%
              
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8), 
                ),
                child: SizedBox(
                  height: MediaQuery.of(context).size.height * 0.0875, // 70 / 800
                  width: MediaQuery.of(context).size.width * 0.1867,   // 70 / 375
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
            ),
            SizedBox(height: 5,),
           FutureBuilder<List<SiteCard>>(
  future: _siteCardFuture,
  builder: (context, snapshot) {
    if (snapshot.connectionState == ConnectionState.waiting) {
      return const Center(child: CircularProgressIndicator());
    } else if (snapshot.hasError) {
      return Center(child: Text("Error: ${snapshot.error}"));
    } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
      return const Center(child: Text("No SiteCard available"));
    }

    final sitecards = snapshot.data!;

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: sitecards.length,
      shrinkWrap: true, // prevents infinite height
      physics: const NeverScrollableScrollPhysics(), // avoids nested scroll
      itemBuilder: (context, index) {
        final card = sitecards[index];

        return Card(
          color: Colors.white,
          margin: const EdgeInsets.symmetric(vertical: 8),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
            leading: CircleAvatar(
              radius: 35, // larger circle
              backgroundColor: Colors.grey.shade200,
              child: ClipOval(
                child: card.image != null
                    ? Image.network(
                        "$image_URL${card.image}",
                        width: 70, // increased width
                        height: 70, // increased height
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          width: 70,
                          height: 70,
                          color: Colors.grey.shade300,
                          child: const Icon(Icons.broken_image, size: 30),
                        ),
                      )
                    : Container(
                        width: 70,
                        height: 70,
                        color: Colors.grey.shade300,
                        child: const Icon(Icons.image, size: 30),
                      ),
              ),
            ),
            title: Text(
              card.name,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              'Expires on: ${card.expireDate.toLocal().toString().split(' ')[0]}',
            ),
            trailing: card.isThirdParty
                ? const Icon(Icons.verified, color: Colors.green)
                : const Icon(Icons.warning, color: Colors.orange),
          ),
        );
      },
    );
  },
),
         SizedBox(
  height: 220, // slightly taller for better visual
  child: FutureBuilder<List<FlairModel>>(
    future: _flairviewfuture,
    builder: (context, snapshot) {
      if (snapshot.connectionState == ConnectionState.waiting) {
        return const Center(child: CircularProgressIndicator());
      } else if (snapshot.hasError) {
        return Center(child: Text("Error: ${snapshot.error}"));
      } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
        return const Center(child: Text("No flairs found"));
      }

      final flairs = snapshot.data!;
      final screenWidth = MediaQuery.of(context).size.width;

      return ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        itemCount: flairs.length,
        itemBuilder: (context, index) {
          final flair = flairs[index];
          final imageUrl = (flair.media != null && flair.media!.isNotEmpty)
              ? "$image_URL${flair.media!}"
              : null;

          return Container(
            width: screenWidth * 0.8, // wider card for better UX
            margin: const EdgeInsets.only(right: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  blurRadius: 8,
                  offset: const Offset(2, 4),
                )
              ],
            ),
            child: Stack(
              children: [
                // IMAGE BACKGROUND
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: imageUrl != null
                      ? Image.network(
                          imageUrl,
                          height: 220,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          loadingBuilder: (context, child, progress) {
                            if (progress == null) return child;
                            return Container(
                              height: 220,
                              color: Colors.grey.shade200,
                              child: const Center(
                                child: CircularProgressIndicator(),
                              ),
                            );
                          },
                          errorBuilder: (context, error, stackTrace) => Container(
                            height: 220,
                            color: Colors.grey.shade300,
                            child: const Icon(Icons.broken_image, size: 50),
                          ),
                        )
                      : Container(
                          height: 220,
                          color: Colors.grey.shade300,
                          child: const Icon(Icons.image, size: 50),
                        ),
                ),
                // OVERLAY GRADIENT + TEXT
                Container(
                  height: 220,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    gradient: LinearGradient(
                      colors: [
                       
                        Colors.black.withOpacity(0.5),
                       
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),
                // TEXT CONTENT
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        flair.title,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        flair.subtitle,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.white70,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const Spacer(),
                      Align(
                        alignment: Alignment.bottomRight,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.25),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            "Priority: ${flair.priority}",
                            style: const TextStyle(
                                color: Colors.white, fontSize: 12),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                // TAP EFFECT
                Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () => print("Open: ${flair.link1}"),
                  ),
                ),
              ],
            ),
          );
        },
      );
    },
  ),
),

    


                   SizedBox(height: 10,),
              // Replace all your section header patterns with this consistent approach:
Padding(
  padding: const EdgeInsets.all(8.0),
  child: Row(
    children: [
      Container(
        height: 24,
        width: 4,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.amber.shade300, Colors.orange],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
        ),
      ),
      SizedBox(width: 8),
      Text(
        'Boys Fashion ', // Replace with actual title
        style: TextStyle(
          color: Colors.black54,
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
      Spacer(),
      Container(
        height: 30,
        width: 75,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.amber.shade300, Colors.orange],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Text(
            'View All',
            style: TextStyle(
              color: Color(0xFF2B2F73),
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    ],
  ),
),
              SizedBox(height: 6,),
   Padding(
  padding: const EdgeInsets.all(10.0),
  child: FutureBuilder<List<Product>>(
    future: _productFuture,
    builder: (context, snapshot) {
      if (snapshot.connectionState == ConnectionState.waiting) {
        return const Center(child: CircularProgressIndicator());
      } else if (snapshot.hasError) {
        return Center(child: Text("Error: ${snapshot.error}"));
      } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
        return const Center(child: Text("No products available"));
      } else {
        final products = snapshot.data!;

        return SizedBox(
          height: 250, // increased card height
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: products.length,
            separatorBuilder: (context, index) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final product = products[index];

              final double oldPrice = product.price * 1.2;
              final double newPrice = product.price;

              final String dummyImageUrl = 'https://picsum.photos/200/200?random=$index';

              return Container(
                width: 160, // keep width as before
                decoration: BoxDecoration(
                  color: Colors.white,
                
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                     
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // IMAGE WITH TOP + BOTTOM RADIUS
                    ClipRRect(
                      
                      child: Stack(
                        children: [
                          Image.network(
                            dummyImageUrl,
                            height: 160, // increased image height
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => Container(
                              height: 160,
                              color: Colors.grey.shade300,
                              child: const Icon(Icons.broken_image, size: 50),
                            ),
                          ),
                          Positioned(
                            top: 8,
                            right: 8,
                            child: Icon(
                              Icons.favorite_border,
                              color: Colors.white,
                              size: 22,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // TEXT INFO
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            product.alias,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "₹${newPrice.toStringAsFixed(2)}",
                            style: const TextStyle(
                              fontSize: 13,
                              color: Colors.green,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "₹${oldPrice.toStringAsFixed(2)}",
                            style: const TextStyle(
                              fontSize: 11,
                              color: Colors.grey,
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      }
    },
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
                padding: const EdgeInsets.all(8.0),
                child: FutureBuilder<List<EmbeddedVideo>>(
                  future: _embaddedVideofuture,
                  builder: (context, snapshot) {
                    final size = MediaQuery.of(context).size;
                   if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No video banner found.'));
          }
      
                
                    final videos = snapshot.data!;
                
                    return ListView.builder(
                      shrinkWrap: true, 
                    physics: NeverScrollableScrollPhysics(),
                      padding: const EdgeInsets.all(8),
                      itemCount: videos.length,
                      itemBuilder: (context, index) {
                        final video = videos[index];
                
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4.0),
                          child: Card(
                            elevation: 3,
                            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                            ),
                            child: Container(
                height: size.height * 0.1625,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Colors.black87, Color(0xFF2B2F73)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Stack(
                  children: [
                    // Right video placeholder
                    Positioned(
                      top: 8,
                      right: 3,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          height: size.height * 0.2125,
                          width: size.width * 0.425, // ✅ matches MAC Cosmetics card
                          color: Colors.black26,
                          child: const Icon(
                            Icons.video_library,
                            color: Colors.white70,
                            size: 40,
                          ),
                        ),
                      ),
                    ),
                
                    // Video title
                    Positioned(
                      top: size.height * 0.0375,
                      left: size.width * 0.045,
                      child: ShaderMask(
                        blendMode: BlendMode.srcIn,
                        shaderCallback: (bounds) => LinearGradient(
                          colors: [Colors.amber.shade300, Colors.orange],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ).createShader(bounds),
                        child: Text(
                          "Video ID: ${video.id}",
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                
                    // Time
                    Positioned(
                      top: size.height * 0.06625,
                      left: size.width * 0.045,
                      child: Text(
                        "Time: ${video.time}",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 8,
                        ),
                      ),
                    ),
                
                    // Priority
                    Positioned(
                      top: size.height * 0.0925,
                      left: size.width * 0.0725,
                      child: Text(
                        "Priority: ${video.priority}",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                
                    // Autoplay indicator
                    Positioned(
                      bottom: 8,
                      left: size.width * 0.045,
                      child: Row(
                        children: [
                          Icon(
                            video.isAutoplay ? Icons.play_arrow : Icons.pause,
                            color:
                                video.isAutoplay ? Colors.green : Colors.red,
                            size: 16,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            video.isAutoplay
                                ? "Autoplay ON"
                                : "Autoplay OFF",
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),


            SizedBox(height: 10,),
                 // Replace all your section header patterns with this consistent approach:
Padding(
  padding: const EdgeInsets.all(8.0),
  child: Row(
    children: [
      Container(
        height: 24,
        width: 4,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.amber.shade300, Colors.orange],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
        ),
      ),
      SizedBox(width: 8),
      Text(
        'Books', // Replace with actual title
        style: TextStyle(
          color: Colors.black54,
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
      Spacer(),
      Container(
        height: 30,
        width: 75,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.amber.shade300, Colors.orange],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Text(
            'View All',
            style: TextStyle(
              color: Color(0xFF2B2F73),
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    ],
  ),
),
              SizedBox(height: 10,),
                     
      Padding(
  padding: const EdgeInsets.all(10.0),
  child: FutureBuilder<List<Product>>(
    future: _productFuture,
    builder: (context, snapshot) {
      if (snapshot.connectionState == ConnectionState.waiting) {
        return const Center(child: CircularProgressIndicator());
      } else if (snapshot.hasError) {
        return Center(child: Text("Error: ${snapshot.error}"));
      } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
        return const Center(child: Text("No products available"));
      } else {
        final products = snapshot.data!;
        
        return SizedBox(
          height: 250, // this controls overall list height
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: products.length,
            separatorBuilder: (context, index) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final product = products[index];
              
              final double oldPrice = product.price * 1.2;
              final double newPrice = product.price;
              
              // Different dummy images for variety
           final imageUrl = product.icon; // ✔️ this should be the actual URL
               // 🖼️ IMAGE DEBUG PRINT - Add this
  print('🖼️ Product: ${product.alias}');
  print('🆔 ID: ${product.id}');
  print('💰 Price: ₹${product.price}');
  print('🖼️ Image Data: $imageUrl');
  print('📏 Data Length: ${imageUrl.length} characters');
  print('🔍 Contains HTTP: ${imageUrl.contains("http")}');
  print('🔍 Is JSON/Object: ${imageUrl.contains("{")}');
  print('🔍 Contains Media: ${imageUrl.contains("media")}');
  print('---');
              
            return Container(
                width: 160, // keep width as before
                decoration: BoxDecoration(
                  color: Colors.white,
                
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // IMAGE WITH TOP + BOTTOM RADIUS
                    ClipRRect(
                      
                      child: Stack(
                        children: [
                          Image.network(
                           imageUrl,
                            height: 160, // increased image height
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => Container(
                              height: 160,
                              width: double.infinity,
                              color: Colors.grey.shade300,
                              child: const Icon(Icons.broken_image, size: 50),
                            ),
                          ),
                          Positioned(
                            top: 8,
                            right: 8,
                            child: Icon(
                              Icons.favorite_border,
                              color: Colors.white,
                              size: 22,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // TEXT INFO
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            product.alias,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "₹${newPrice.toStringAsFixed(2)}",
                            style: const TextStyle(
                              fontSize: 13,
                              color: Colors.green,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "₹${oldPrice.toStringAsFixed(2)}",
                            style: const TextStyle(
                              fontSize: 11,
                              color: Colors.grey,
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      }
    },
  ),
),
    
            SizedBox(height: 10,),
                           // Replace all your section header patterns with this consistent approach:
Padding(
  padding: const EdgeInsets.all(8.0),
  child: Row(
    children: [
      Container(
        height: 24,
        width: 4,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.amber.shade300, Colors.orange],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
        ),
      ),
      SizedBox(width: 8),
      Text(
        'Saic oils and Others', // Replace with actual title
        style: TextStyle(
          color: Colors.black54,
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
      Spacer(),
      GestureDetector(onTap: (){
        Navigator.push(context,MaterialPageRoute(builder: (context)=>ProductViewAll()));
      },
        child: Container(
          height: 30,
          width: 75,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.amber.shade300, Colors.orange],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
            child: Text(
              'View All',
              style: TextStyle(
                color: Color(0xFF2B2F73),
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    ],
  ),
),
  
            
          
            
            SizedBox(height: 8,),
  // In Homepage.dart - Replace the product item builder with this corrected version
Padding(
  padding: const EdgeInsets.all(10.0),
  child: FutureBuilder<List<Product>>(
    future: _productFuture,
    builder: (context, snapshot) {
      if (snapshot.connectionState == ConnectionState.waiting) {
        return const Center(child: CircularProgressIndicator());
      } else if (snapshot.hasError) {
        return Center(child: Text("Error: ${snapshot.error}"));
      } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
        return const Center(child: Text("No products available"));
      } else {
        final products = snapshot.data!;
        
        return SizedBox(
          height: 250,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: products.length,
            separatorBuilder: (context, index) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final product = products[index];
              final double oldPrice = product.price * 1.2;
              final double newPrice = product.price;
                final imageUrl = product.icon; // ✔️ this should be the actual URL
               // 🖼️ IMAGE DEBUG PRINT - Add this
  print('🖼️ Product: ${product.alias}');
  print('🆔 ID: ${product.id}');
  print('💰 Price: ₹${product.price}');
  print('🖼️ Image Data: $imageUrl');
  print('📏 Data Length: ${imageUrl.length} characters');
  print('🔍 Contains HTTP: ${imageUrl.contains("http")}');
  print('🔍 Is JSON/Object: ${imageUrl.contains("{")}');
  print('🔍 Contains Media: ${imageUrl.contains("media")}');
  print('---');
              
              return Consumer<WishlistProvider>(
  builder: (context, wishlistProvider, child) {
    final isWishlisted = wishlistProvider.isProductWishlisted(product.id);

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductScreen(productId: product.id),
          ),
        );
      },
      child: Container(
        width: 160, // 👈 same as first container
        height: 250, // 👈 fixed height
        decoration: BoxDecoration(
          color: Colors.white,
   
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
             
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🖼️ Image section
            ClipRRect(
              borderRadius: const BorderRadius.only(
              
              ),
              child: Stack(
                children: [
                  Image.network(
                    product.icon,
                    height: 160, // 👈 image height
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      height: 160,
                      width: double.infinity,
                      color: Colors.grey.shade300,
                      child: const Icon(Icons.broken_image, size: 40),
                    ),
                  ),
                  Positioned(
                    top: 4,
                    right: 4,
                    child: IconButton(
                      icon: Icon(
                        isWishlisted ? Icons.favorite : Icons.favorite_border,
                        color: Colors.white,
                        size: 20,
                      ),
                      onPressed: () async {
                        await wishlistProvider.toggleWishlist(product.id);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              isWishlisted
                                  ? 'Removed from wishlist'
                                  : 'Added to wishlist',
                            ),
                            duration: const Duration(seconds: 1),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

           
            Padding(
              padding: const EdgeInsets.all(6.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.alias,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "₹${newPrice.toStringAsFixed(2)}",
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "₹${oldPrice.toStringAsFixed(2)}",
                    style: const TextStyle(
                      fontSize: 11,
                      color: Colors.grey,
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  },
);

            },
          ),
        );
      }
    },
  ),
),
SizedBox(height: 10),
FutureBuilder<List<SiteFeedback>>(
  future: _feedbackFuture,
  builder: (context, snapshot) {
    if (snapshot.connectionState == ConnectionState.waiting) {
      return const Center(child: CircularProgressIndicator());
    } else if (snapshot.hasError) {
      return Center(
        child: Text(
          'Error: ${snapshot.error}',
          style: const TextStyle(color: Colors.red),
        ),
      );
    } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
      return const Center(
        child: Text(
          'No feedback found.',
          style: TextStyle(color: Colors.grey),
        ),
      );
    }

    final feedbacks = snapshot.data!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            'User Feedback',
            style: TextStyle(
              color: Colors.black54,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 5),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: feedbacks.length,
          itemBuilder: (context, index) {
            final fb = feedbacks[index];
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 3,
                child: ListTile(
                
                  title: Text(
                    fb.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                  subtitle: Text(
                    fb.message,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: fb.status.toLowerCase() == 'approved'
                          ? Colors.green.shade100
                          : Colors.orange.shade100,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      fb.status,
                      style: TextStyle(
                        color: fb.status.toLowerCase() == 'approved'
                            ? Colors.green.shade800
                            : Colors.orange.shade800,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  },
),
            SizedBox(height: 10,),
FutureBuilder<List<SocialMediaIcon>>(
      future: _socialIconsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(
            child: CircularProgressIndicator(color: Color(0xFF2B2F73)),
          );
        } else if (snapshot.hasError) {
          return Center(
            child: Text(
              'Error loading social links',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          );
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return Center(
            child: Text(
              'No social links',
              style: TextStyle(color: Colors.white70, fontStyle: FontStyle.italic),
            ),
          );
        } else {
          final icons = snapshot.data!;
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: icons.map((icon) {
                final displayTitle = icon.title.isNotEmpty ? icon.title : 'No title';
                final imageUrl = '$image_URL${icon.icon}';
                final link = icon.link.isNotEmpty ? icon.link : '';

                print('Loading image: $imageUrl');

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: GestureDetector(
                    onTap: () {
                      if (link.isNotEmpty) launchUrl(Uri.parse(link));
                    },
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minWidth: 100,
                        maxWidth: 100,
                        minHeight: 110,
                        maxHeight: 110,
                      ),
                      child: Card(
                        color: Color(0xFF2B2F73),
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircleAvatar(
                              radius: 25,
                              backgroundColor: Colors.white.withOpacity(0.2),
                              child: ClipOval(
                                child: Image.network(
                                  imageUrl.isNotEmpty
                                      ? imageUrl
                                      : 'https://via.placeholder.com/30',
                                  height: 30,
                                  width: 30,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => Icon(
                                    Icons.link,
                                    color: Colors.red,
                                    size: 28,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 12),
                            Text(
                              displayTitle,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          );
        }
      },
    ),



              
              ]
              )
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
          
        ),
        */
        )
      )
      );
    
  }
}



