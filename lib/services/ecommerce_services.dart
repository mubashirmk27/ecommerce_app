import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_ecommerce_app/services/service_models.dart';

class EcommerceServices {
  // 📚 Google Books API (Programming Books)
  static Future<List<ServiceModels>> fetchBooks() async {
    return _fetchFromUrl(
      'https://www.googleapis.com/books/v1/volumes?q=programming&filter=paid-ebooks',
      isGoogleBooks: true,
    );
  }

  // 💍 Handcrafts - Jewelry (Fake Store API)
  static Future<List<ServiceModels>> fetchHandcraft() async {
    return _fetchFromUrl(
      'https://fakestoreapi.com/products/category/jewelery',
    );
  }

  // 🧸 Kidswear - Mock from Fake Store
  static Future<List<ServiceModels>> fetchKidswear() async {
    return _fetchFromUrl(
       'https://dummyjson.com/products/category/womens-dresses',
    );
  }

  // 👜 Accessories (fake URL - needs Mocky or real)
  static Future<List<ServiceModels>> fetchAccessories() async {
    return _fetchFromUrl(
      'https://example.com/api/accessories',
    );
  }

  // 🛒 Food/Grocery - DummyJSON (FIXED)
  static Future<List<ServiceModels>> fetchFoodProducts() async {
    return _fetchFromUrl(
      'https://dummyjson.com/products/category/groceries',
    );
    
  }

  // 💄 Beauty (fake URL - needs Mocky or real)
  static Future<List<ServiceModels>> fetchBeuty() async {
    return _fetchFromUrl(
      'http://makeup-api.herokuapp.com/api/v1/products.json',
    );
  }

  // 💊 Supplements (fake URL - needs Mocky or real)
  static Future<List<ServiceModels>> fetchsuppliments() async {
    return _fetchFromUrl(
    "https://dummyjson.com/products/category/groceries",
    );
  }

  // 🔁 Shared method for all APIs
  static Future<List<ServiceModels>> _fetchFromUrl(
    String url, {
    bool isGoogleBooks = false,
  }) async {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);

      final List data = isGoogleBooks
          ? (json['items'] ?? [])                   
          : (json is List)
              ? json                                 
              : (json['products'] ?? []);            

      return data.map((e) => ServiceModels.fromJson(e)).toList();
    } else {
      throw Exception(' Failed to load data from $url');
    }
  }
}
