import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce_app/core/error/failures.dart';
import 'package:flutter_ecommerce_app/features/coupons/domain/entities/coupon.dart';

abstract class CouponRepository {
  Future<Either<Failure, List<Coupon>>> getCoupons();
  Future<Either<Failure, void>> markCouponAsUsed(String code, String userId);
}
