import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_ecommerce_app/core/error/firebase_error_handler.dart';
import 'package:flutter_ecommerce_app/features/coupons/data/datasources/coupon_remote_data_source.dart';
import 'package:flutter_ecommerce_app/features/coupons/data/models/coupon_model.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: CouponRemoteDataSource)
class CouponFirestoreDataSource implements CouponRemoteDataSource {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Future<List<CouponModel>> getCoupons() async {
    try {
      final snapshot = await _firestore.collection('coupons').get();
      
      return snapshot.docs.map((doc) {
        return CouponModel.fromJson(doc.data(), documentId: doc.id);
      }).toList();
    } catch (e) {
      throw FirebaseErrorHandler.handle(e);
    }
  }

  @override
  Future<void> markCouponAsUsed(String code, String userId) async {
    try {
      final querySnapshot = await _firestore
          .collection('coupons')
          .where('code', isEqualTo: code)
          .limit(1)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        await querySnapshot.docs.first.reference.update({
          'usedBy': FieldValue.arrayUnion([userId]),
        });
      }
    } catch (e) {
      throw FirebaseErrorHandler.handle(e);
    }
  }
}
