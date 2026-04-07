import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter_ecommerce_app/core/error/exceptions.dart';
import 'package:flutter_ecommerce_app/core/error/firebase_error_handler.dart';
import 'package:flutter_ecommerce_app/features/products/data/models/product_model.dart';
import 'wishlist_remote_data_source.dart';

@LazySingleton(as: WishlistRemoteDataSource)
class WishlistFirestoreDataSource implements WishlistRemoteDataSource {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;

  WishlistFirestoreDataSource({required this.firestore, required this.auth});

  CollectionReference get _wishlistCollection {
    final user = auth.currentUser;
    if (user == null) {
      throw AuthException(message: 'errors.auth.unauthenticated');
    }
    return firestore.collection('users').doc(user.uid).collection('wishlist');
  }

  @override
  Future<List<int>> getWishlist() async {
    try {
      final snapshot = await _wishlistCollection.get();
      return snapshot.docs
          .map((doc) => (doc.data() as Map<String, dynamic>)['productId'] as num?)
          .where((id) => id != null)
          .map((id) => id!.toInt())
          .toList();
    } catch (e) {
      throw FirebaseErrorHandler.handle(e);
    }
  }

  @override
  Future<void> addToWishlist(ProductModel product) async {
    try {
      await _wishlistCollection.doc(product.id.toString()).set({
        'productId': product.id,
      });
    } catch (e) {
      throw FirebaseErrorHandler.handle(e);
    }
  }

  @override
  Future<void> removeFromWishlist(int productId) async {
    try {
      await _wishlistCollection.doc(productId.toString()).delete();
    } catch (e) {
      throw FirebaseErrorHandler.handle(e);
    }
  }
}
