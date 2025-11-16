import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:grocery_app/features/categories/data/models/product_model.dart';

class FavoritesService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// Get the current user's UID
  String? get _currentUserUID => _auth.currentUser?.uid;

  /// Add a product to the user's favorites
  Future<void> addProductToFavorites(ProductModel product) async {
    final userUID = _currentUserUID;
    if (userUID == null) {
      throw Exception('User not authenticated');
    }

    try {
      await _firestore
          .collection('favorites')
          .doc(userUID)
          .collection('userFavorites')
          .doc(product.id)
          .set(product.toJson());
    } catch (e) {
      throw Exception('Failed to add product to favorites: $e');
    }
  }

  /// Remove a product from the user's favorites
  Future<void> removeProductFromFavorites(String productId) async {
    final userUID = _currentUserUID;
    if (userUID == null) {
      throw Exception('User not authenticated');
    }

    try {
      await _firestore
          .collection('favorites')
          .doc(userUID)
          .collection('userFavorites')
          .doc(productId)
          .delete();
    } catch (e) {
      throw Exception('Failed to remove product from favorites: $e');
    }
  }

  /// Check if a product is in the user's favorites
  Future<bool> isProductInFavorites(String productId) async {
    final userUID = _currentUserUID;
    if (userUID == null) {
      throw Exception('User not authenticated');
    }

    try {
      final doc = await _firestore
          .collection('favorites')
          .doc(userUID)
          .collection('userFavorites')
          .doc(productId)
          .get();
      return doc.exists;
    } catch (e) {
      throw Exception('Failed to check if product is in favorites: $e');
    }
  }

  /// Get all favorite products for the current user
  Stream<List<ProductModel>> getFavoriteProducts() {
    final userUID = _currentUserUID;
    if (userUID == null) {
      throw Exception('User not authenticated');
    }

    try {
      return _firestore
          .collection('favorites')
          .doc(userUID)
          .collection('userFavorites')
          .snapshots()
          .map((snapshot) {
            return snapshot.docs
                .map((doc) => ProductModel.fromJson(doc.data()))
                .toList();
          });
    } catch (e) {
      throw Exception('Failed to get favorite products: $e');
    }
  }
}
