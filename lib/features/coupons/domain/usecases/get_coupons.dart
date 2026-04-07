import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce_app/core/error/failures.dart';
import 'package:flutter_ecommerce_app/core/usecase/usecase.dart';
import 'package:flutter_ecommerce_app/features/coupons/domain/entities/coupon.dart';
import 'package:flutter_ecommerce_app/features/coupons/domain/repositories/coupon_repository.dart';

class GetCoupons implements UseCase<List<Coupon>, NoParams> {
  final CouponRepository repository;

  GetCoupons(this.repository);

  @override
  Future<Either<Failure, List<Coupon>>> call(NoParams params) async {
    return await repository.getCoupons();
  }
}
