import 'package:flutter_ecommerce_app/features/coupons/data/models/coupon_model.dart';

abstract class CouponRemoteDataSource {
  Future<List<CouponModel>> getCoupons();
  Future<void> markCouponAsUsed(String code, String userId);
}
