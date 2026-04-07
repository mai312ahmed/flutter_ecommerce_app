import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
import '../models/cart_item_model.dart';
import 'cart_remote_data_source.dart';

@LazySingleton(as: CartRemoteDataSource)
class CartFirestoreDataSource implements CartRemoteDataSource {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;

  CartFirestoreDataSource({required this.firestore, required this.auth});

  String? get _userId => auth.currentUser?.uid;
  CollectionReference get _cartCollection =>
      firestore.collection('users').doc(_userId).collection('cart');

  @override
  Future<List<Map<String, dynamic>>> getCartItems() async {
    if (_userId == null) return [];

    final snapshot = await _cartCollection.get();
    return snapshot.docs
        .map((doc) => doc.data() as Map<String, dynamic>)
        .toList();
  }

  @override
  Future<void> addToCart(CartItemModel item) async {
    if (_userId == null) return;

    final key = _generateKey(item);
    await _cartCollection.doc(key).set(item.toJson());
  }

  @override
  Future<void> removeFromCart(String key) async {
    if (_userId == null) return;

    await _cartCollection.doc(key).delete();
  }

  @override
  Future<void> updateCartItem(CartItemModel item) async {
    if (_userId == null) return;

    final key = _generateKey(item);
    await _cartCollection.doc(key).update(item.toJson());
  }

  @override
  Future<void> clearCart() async {
    if (_userId == null) return;

    final snapshot = await _cartCollection.get();
    final batch = firestore.batch();
    for (var doc in snapshot.docs) {
      batch.delete(doc.reference);
    }
    await batch.commit();
  }

  String _generateKey(CartItemModel item) {
    return '${item.productModel.id}_${item.color ?? "null"}_${item.size ?? "null"}';
  }
}
