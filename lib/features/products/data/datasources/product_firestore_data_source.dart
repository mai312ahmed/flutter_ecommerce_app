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
      debugPrint('🔍 [ProductFirestore] getProductById called with id=$id (type: ${id.runtimeType})');

      // First try by document ID (for seeded data with numeric doc IDs)
      final docById = await _firestore
          .collection('products')
          .doc(id.toString())
          .get();

      debugPrint('🔍 [ProductFirestore] doc("$id").exists = ${docById.exists}');

      if (docById.exists) {
        final data = docById.data() as Map<String, dynamic>;
        debugPrint('✅ [ProductFirestore] Found by doc ID: ${data['id']}');
        return ProductModel.fromJson(data);
      }

      // Fallback: query by the 'id' field (for auto-generated doc IDs)
      debugPrint('🔍 [ProductFirestore] Trying where("id", isEqualTo: $id)...');
      final snapshot = await _firestore
          .collection('products')
          .where('id', isEqualTo: id)
          .limit(1)
          .get();

      debugPrint('🔍 [ProductFirestore] Query result count: ${snapshot.docs.length}');

      if (snapshot.docs.isEmpty) {
        // Try with the id as a string in case it was stored differently
        debugPrint('⚠ [ProductFirestore] Not found by int id. Trying string "$id"...');
        final snapshotStr = await _firestore
            .collection('products')
            .where('id', isEqualTo: id.toString())
            .limit(1)
            .get();
        debugPrint('🔍 [ProductFirestore] String query result: ${snapshotStr.docs.length}');

        if (snapshotStr.docs.isEmpty) {
          // Log first few products to understand the collection structure
          final sample = await _firestore.collection('products').limit(3).get();
          debugPrint('🔍 [ProductFirestore] Sample docs (${sample.docs.length}):');
          for (final doc in sample.docs) {
            final data = doc.data();
            debugPrint('   docId=${doc.id}, id=${data['id']} (${data['id']?.runtimeType})');
          }
          throw FirebaseErrorHandler.handle(
            FirebaseException(plugin: 'firestore', code: 'not-found'),
          );
        }
        final data = snapshotStr.docs.first.data();
        return ProductModel.fromJson(data);
      }

      final data = snapshot.docs.first.data();
      return ProductModel.fromJson(data);
    } catch (e) {
      throw FirebaseErrorHandler.handle(e);
    }
  }

  @override
  Future<List<String>> getCategories() async {
    return appCategories.map((e) => e['name'] as String).toList();
  }
}
