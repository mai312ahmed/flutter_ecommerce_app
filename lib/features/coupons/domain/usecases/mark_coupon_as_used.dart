import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce_app/core/error/failures.dart';
import 'package:flutter_ecommerce_app/core/usecase/usecase.dart';
import 'package:flutter_ecommerce_app/features/coupons/domain/repositories/coupon_repository.dart';

class MarkCouponAsUsedParams {
  final String code;
  final String userId;

  MarkCouponAsUsedParams({required this.code, required this.userId});
}

class MarkCouponAsUsed implements UseCase<void, MarkCouponAsUsedParams> {
  final CouponRepository repository;

  MarkCouponAsUsed(this.repository);

  @override
  Future<Either<Failure, void>> call(MarkCouponAsUsedParams params) async {
    return await repository.markCouponAsUsed(params.code, params.userId);
  }
}
