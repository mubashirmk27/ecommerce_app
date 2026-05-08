import 'package:flutter/foundation.dart';
import 'package:flutter_ecommerce_app/about/models/product_model.dart';
import 'package:flutter_ecommerce_app/sevices/auth_service.dart';

import 'package:flutter_ecommerce_app/sevices/whishlistservice.dart';
import 'package:flutter_ecommerce_app/token.dart';

class WishlistProvider with ChangeNotifier {
  final WishlistService _wishlistService = WishlistService();
  
  Set<int> _wishlistedProductIds = {};
  Set<int> get wishlistedProductIds => _wishlistedProductIds;

  bool isProductWishlisted(int productId,) => _wishlistedProductIds.contains(productId);
  
Future<String?> _getToken() async {
    return await AuthService().getToken();
  }
 Future<void> toggleWishlist(int productId) async {
  try {
    final token = await _getToken();
    if (token == null) return;

    // 🔹 get logged-in user id
    final userId = await AuthService().getUserId();
    if (userId == null) return;  

    if (isProductWishlisted(productId)) {
      final wishlistItems = await _wishlistService.getWishlist();
      final wishlistItem = wishlistItems.firstWhere(
        (item) => item.product?.id == productId,
        orElse: () => Wishlist(id: -1, product: null),
      );
      if (wishlistItem.id != -1) {
        await _wishlistService.removeFromWishlist(wishlistItem.id);
        _wishlistedProductIds.remove(productId);
      }
    } else {
      await _wishlistService.addToWishlist(productId,); 
      _wishlistedProductIds.add(productId);
    }

    notifyListeners();
  } catch (e) {
    print('Error toggling wishlist: $e');
  }
}

  Future<void> removeProduct(int productId) async {
  try {
    final wishlistItems = await _wishlistService.getWishlist();
    final wishlistItem = wishlistItems.firstWhere(
      (item) => item.product?.id == productId,
      orElse: () => Wishlist(id: -1, product: null),
    );

    if (wishlistItem.id != -1) {
      await _wishlistService.removeFromWishlist( wishlistItem.id);
      _wishlistedProductIds.remove(productId);
      notifyListeners(); // 🔑 notify Listeners to update UI
    }
  } catch (e) {
    print('Error removing product from wishlist: $e');
  }
}


  Future<void> loadWishlist() async {
    try {
      final wishlistItems = await _wishlistService.getWishlist();
      _wishlistedProductIds = wishlistItems
          .where((item) => item.product != null)
          .map((item) => item.product!.id)
          .toSet();
      notifyListeners();
    } catch (e) {
      print('Error loading wishlist: $e');
    }
  }

  void clearWishlist() {
    _wishlistedProductIds.clear();
    notifyListeners();
  }}