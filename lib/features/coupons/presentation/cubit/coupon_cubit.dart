import 'package:easy_localization/easy_localization.dart';
import '../../../../core/cubit/base_cubit.dart';
import '../../../../core/usecase/usecase.dart';
import '../../domain/entities/coupon.dart';
import '../../domain/usecases/get_coupons.dart';
import '../../domain/usecases/mark_coupon_as_used.dart';
import 'package:equatable/equatable.dart';

part 'coupon_state.dart';

class CouponCubit extends BaseCubit<CouponState> {
  final GetCoupons getCoupons;
  final MarkCouponAsUsed markCouponAsUsed;

  CouponCubit({required this.getCoupons, required this.markCouponAsUsed})
    : super(const CouponState());

  Future<void> loadCoupons(String? userId) async {
    safeEmit(state.copyWith(status: CouponStatus.loading));
    final result = await getCoupons(NoParams());
    result.fold(
      (failure) => safeEmit(
        state.copyWith(
          status: CouponStatus.error,
          errorMessage: 'coupons.load_error'.tr(),
        ),
      ),
      (coupons) {
        final now = DateTime.now();

        final validCoupons = coupons.where((coupon) {
          final isNotExpired =
              coupon.expiryDate == null || coupon.expiryDate!.isAfter(now);
          final isActive = coupon.isActive;

          return isActive && isNotExpired;
        }).toList();

        if (userId != null) {
          final availableCoupons = validCoupons.where((coupon) {
            return coupon.usedBy == null || !coupon.usedBy!.contains(userId);
          }).toList();

          safeEmit(
            state.copyWith(
              status: CouponStatus.loaded,
              coupons: availableCoupons,
            ),
          );
        } else {
          safeEmit(
            state.copyWith(status: CouponStatus.loaded, coupons: validCoupons),
          );
        }
      },
    );
  }

  Future<void> useCoupon(String code, String userId) async {
    final result = await markCouponAsUsed(
      MarkCouponAsUsedParams(code: code, userId: userId),
    );
    result.fold(
      (failure) => safeEmit(
        state.copyWith(
          status: CouponStatus.error,
          errorMessage: 'coupons.use_error'.tr(),
        ),
      ),
      (_) => loadCoupons(userId),
    );
  }
}
