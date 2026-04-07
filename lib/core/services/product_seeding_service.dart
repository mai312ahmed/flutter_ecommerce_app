import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_ecommerce_app/features/categories/data/static_categories.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class ProductSeedingService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> seedAll() async {
    debugPrint('?? [Firestore] Starting data check…');
    await Future.wait([
      seedProducts(),
      seedCategories(),
      seedCoupons(),
      seedBanners(),
    ]);
    debugPrint('? [Firestore] All checks completed.');
  }

  Future<void> seedProducts() async {
    try {
      debugPrint('? [Firestore] Checking products collection…');
      final snapshot = await _firestore.collection('products').limit(1).get();

      if (snapshot.docs.isEmpty) {
        debugPrint(
          '?? [Firestore] Products collection is empty or does not exist. '
          'Please upload product data through the Firebase console or an '
          'admin tool.',
        );
        return;
      }

      debugPrint(
        '? [Firestore] Products collection exists '
        '(${snapshot.docs.length}+ document(s) found).',
      );
    } on FirebaseException catch (e) {
      debugPrint(
        '? [Firestore] Products check failed – '
        'Firebase error [${e.code}]: ${e.message}',
      );
    } catch (e) {
      debugPrint('? [Firestore] Products check failed – unexpected error: $e');
    }
  }

  Future<bool> forceSeed() => forceSeedProducts();

  Future<bool> forceSeedProducts() async {
    debugPrint(
      '?? [Firestore] forceSeedProducts: no local product data source. '
      'Add products via the Firebase console.',
    );
    return false;
  }

  Future<void> seedCategories() async {
    try {
      final collection = _firestore.collection('categories');
      final snapshot = await collection.limit(1).get();

      if (snapshot.docs.isNotEmpty) {
        debugPrint('? [Firestore] Categories already exist.');
        return;
      }

      debugPrint('? [Firestore] Uploading categories from static list…');
      final batch = _firestore.batch();

      for (final category in appCategories) {
        final data = Map<String, dynamic>.from(category)..remove('icon');

        if (data['subcategories'] != null) {
          data['subcategories'] = (data['subcategories'] as List)
              .map(
                (sub) =>
                    Map<String, dynamic>.from(sub as Map<String, dynamic>)
                      ..remove('icon'),
              )
              .toList();
        }

        batch.set(collection.doc(), data);
      }

      await batch.commit();
      debugPrint('? [Firestore] ${appCategories.length} categories uploaded.');
    } on FirebaseException catch (e) {
      debugPrint(
        '? [Firestore] Categories failed – '
        'Firebase error [${e.code}]: ${e.message}',
      );
    } catch (e) {
      debugPrint('? [Firestore] Categories failed – unexpected error: $e');
    }
  }

  Future<void> seedCoupons() async {
    try {
      debugPrint('? [Firestore] Checking coupons collection…');
      final snapshot = await _firestore.collection('coupons').limit(1).get();

      if (snapshot.docs.isEmpty) {
        debugPrint(
          '?? [Firestore] Coupons collection is empty or does not exist. '
          'Please add coupons via the Firebase console.',
        );
        return;
      }

      debugPrint(
        '? [Firestore] Coupons collection exists '
        '(${snapshot.docs.length}+ document(s) found).',
      );
    } on FirebaseException catch (e) {
      debugPrint(
        '? [Firestore] Coupons check failed – '
        'Firebase error [${e.code}]: ${e.message}',
      );
    } catch (e) {
      debugPrint('? [Firestore] Coupons check failed – unexpected error: $e');
    }
  }

  Future<void> seedBanners() async {
    try {
      debugPrint('? [Firestore] Checking banners collection…');
      final snapshot = await _firestore
          .collection('banners')
          .get(); // Get all to be sure

      if (snapshot.docs.isEmpty) {
        debugPrint(
          '? [Firestore] Banners check: Collection "banners" returned 0 documents.',
        );
        return;
      }

      debugPrint(
        '? [Firestore] Banners collection check: Found ${snapshot.docs.length} documents.',
      );
      for (var doc in snapshot.docs) {
        debugPrint('   - Banner ID: ${doc.id}, Data: ${doc.data()}');
      }
    } on FirebaseException catch (e) {
      debugPrint(
        '? [Firestore] Banners check failed – '
        'Firebase error [${e.code}]: ${e.message}',
      );
    } catch (e) {
      debugPrint('? [Firestore] Banners check failed – unexpected error: $e');
    }
  }
}

