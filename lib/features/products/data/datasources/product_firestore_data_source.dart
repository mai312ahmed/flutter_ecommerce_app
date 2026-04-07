import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_ecommerce_app/core/error/firebase_error_handler.dart';
import 'package:flutter_ecommerce_app/features/categories/data/static_categories.dart';
import 'package:flutter_ecommerce_app/features/products/data/datasources/product_remote_data_source.dart';
import 'package:flutter_ecommerce_app/features/products/data/models/product_model.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: ProductRemoteDataSource)
class ProductFirestoreDataSource implements ProductRemoteDataSource {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Future<List<ProductModel>> getProducts({
    List<String>? categories,
    String? languageCode,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      Query query = _firestore.collection('products');

      if (categories != null && categories.isNotEmpty) {
        final firstKey = categories.first.toLowerCase();
        final isSubcategory = firstKey.contains('subcategories.');
        final queryField = isSubcategory ? 'subcategory' : 'category';

        final validCategories = categories.where((c) => c.isNotEmpty).toList();

        if (validCategories.isNotEmpty) {
          query = query.where(queryField, whereIn: validCategories);
        }
      }

      query = query.limit(limit * page);

      final snapshot = await query.get();

      return snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        try {
          return ProductModel.fromJson(data);
        } catch (err) {
          debugPrint(
            '⚠ [Firestore] Mapping error for product ${data['id']}: $err',
          );
          rethrow;
        }
      }).toList();
    } catch (e) {
      debugPrint('⚠ [Firestore] Error fetching products: $e');
      throw FirebaseErrorHandler.handle(e);
    }
  }

  @override
  Future<ProductModel> getProductById(int id) async {
    try {
      final doc = await _firestore
          .collection('products')
          .doc(id.toString())
          .get();

      if (!doc.exists) {
        throw FirebaseErrorHandler.handle(
          FirebaseException(plugin: 'firestore', code: 'not-found'),
        );
      }
      return ProductModel.fromJson(doc.data() as Map<String, dynamic>);
    } catch (e) {
      throw FirebaseErrorHandler.handle(e);
    }
  }

  @override
  Future<List<String>> getCategories() async {
    return appCategories.map((e) => e['name'] as String).toList();
  }
}
