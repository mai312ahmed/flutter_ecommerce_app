import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce_app/core/error/failures.dart';
import 'package:flutter_ecommerce_app/features/coupons/data/datasources/coupon_remote_data_source.dart';
import 'package:flutter_ecommerce_app/features/coupons/domain/entities/coupon.dart';
import 'package:flutter_ecommerce_app/features/coupons/domain/repositories/coupon_repository.dart';

class CouponRepositoryImpl implements CouponRepository {
  final CouponRemoteDataSource remoteDataSource;

  CouponRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<Coupon>>> getCoupons() async {
    try {
      final remoteCoupons = await remoteDataSource.getCoupons();
      return Right(remoteCoupons);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> markCouponAsUsed(
    String code,
    String userId,
  ) async {
    try {
      await remoteDataSource.markCouponAsUsed(code, userId);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
