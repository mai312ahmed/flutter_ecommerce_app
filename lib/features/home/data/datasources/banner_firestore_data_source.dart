import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_ecommerce_app/core/error/exceptions.dart';
import '../models/banner_model.dart';
import '../../domain/entities/banner.dart';
import 'banner_remote_data_source.dart';

class BannerFirestoreDataSource implements BannerRemoteDataSource {
  final FirebaseFirestore _firestore;

  BannerFirestoreDataSource(this._firestore);

  @override
  Future<List<BannerEntity>> getActiveBanners() async {
    try {
      debugPrint(
        'DEBUG: BannerFirestoreDataSource.getActiveBanners querying...',
      );
      final snapshot = await _firestore
          .collection('banners')
          .where('isActive', isEqualTo: true)
          .get();

      debugPrint(
        'DEBUG: BannerFirestoreDataSource found ${snapshot.docs.length} active banners',
      );
      return snapshot.docs
          .map((doc) => BannerModel.fromJson(doc.data(), doc.id))
          .toList();
    } on FirebaseException catch (e) {
      throw ServerException(message: 'Failed to fetch banners: ${e.message}');
    } catch (e) {
      throw ServerException(message: 'Unexpected error fetching banners: $e');
    }
  }
}
