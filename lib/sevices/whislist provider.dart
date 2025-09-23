import 'package:flutter/foundation.dart';
import 'package:flutter_ecommerce_app/about/models/product_model.dart';

import 'package:flutter_ecommerce_app/sevices/whishlistservice.dart';

class WishlistProvider with ChangeNotifier {
  final WishlistService _wishlistService = WishlistService();
  
  final String token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ0b2tlbl90eXBlIjoiYWNjZXNzIiwiZXhwIjoxNzU4NjA2MDAzLCJpYXQiOjE3NTg1MTk2MDMsImp0aSI6ImMwMjYwYjk5OTQxNjQ0Nzc5NjRhYzEzYTI5ZmJhMWRiIiwidXNlcl9pZCI6IjE2In0.MDK_1C85Y2vUyiSzyPVk6168NfPzQWfPjqyPIkyOV9s";

  Set<int> _wishlistedProductIds = {};
  Set<int> get wishlistedProductIds => _wishlistedProductIds;

  bool isProductWishlisted(int productId) => _wishlistedProductIds.contains(productId);

  Future<void> toggleWishlist(int productId) async {
    try {
      if (isProductWishlisted(productId)) {
        // First get the wishlist item ID to delete
        final wishlistItems = await _wishlistService.getWishlist(token);
        final wishlistItem = wishlistItems.firstWhere(
          (item) => item.product?.id == productId,
          orElse: () => Wishlist(id: -1, product: null),
        );
        
        if (wishlistItem.id != -1) {
          await _wishlistService.removeFromWishlist(token, wishlistItem.id);
          _wishlistedProductIds.remove(productId);
        }
      } else {
        await _wishlistService.addToWishlist(token, productId);
        _wishlistedProductIds.add(productId);
      }
      notifyListeners();
    } catch (e) {
      print('Error toggling wishlist: $e');
    }
  }
  Future<void> removeProduct(int productId) async {
  try {
    final wishlistItems = await _wishlistService.getWishlist(token);
    final wishlistItem = wishlistItems.firstWhere(
      (item) => item.product?.id == productId,
      orElse: () => Wishlist(id: -1, product: null),
    );

    if (wishlistItem.id != -1) {
      await _wishlistService.removeFromWishlist(token, wishlistItem.id);
      _wishlistedProductIds.remove(productId);
      notifyListeners(); // 🔑 notify Listeners to update UI
    }
  } catch (e) {
    print('Error removing product from wishlist: $e');
  }
}


  Future<void> loadWishlist() async {
    try {
      final wishlistItems = await _wishlistService.getWishlist(token);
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