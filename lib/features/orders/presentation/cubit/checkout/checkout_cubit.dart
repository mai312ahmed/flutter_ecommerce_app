import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_ecommerce_app/core/services/stripe_service.dart';
import 'package:flutter_ecommerce_app/features/address/domain/entities/address.dart';

part 'checkout_state.dart';

class CheckoutCubit extends Cubit<CheckoutState> {
  final StripeService stripeService;

  CheckoutCubit({required this.stripeService}) : super(const CheckoutState());

  void selectAddress(Address address) {
    emit(state.copyWith(selectedAddress: address));
  }

  void selectDefaultAddress(List<Address> addresses) {
    if (state.selectedAddress != null) return;
    try {
      final defaultAddress = addresses.firstWhere((a) => a.isDefault);
      emit(state.copyWith(selectedAddress: defaultAddress));
    } catch (_) {}
  }

  void updatePaymentMethod(String method) {
    emit(state.copyWith(paymentMethod: method));
  }

  Future<bool> processStripePayment(
    double amount, {
    Map<String, String>? metadata,
  }) async {
    emit(state.copyWith(isPaymentProcessing: true));
    try {
      final paymentResult = await stripeService.makePayment(
        amount: amount,
        currency: 'USD',
        metadata: metadata,
      );

      if (paymentResult != PaymentResult.success) {
        emit(
          state.copyWith(
            isPaymentProcessing: false,
            errorMessage: paymentResult == PaymentResult.cancelled
                ? 'checkout.payment_cancelled'
                : 'checkout.payment_error',
          ),
        );
        return false;
      }
      emit(state.copyWith(isPaymentProcessing: false));
      return true;
    } catch (e) {
      emit(
        state.copyWith(
          isPaymentProcessing: false,
          errorMessage: 'checkout.payment_error',
        ),
      );
      return false;
    }
  }
}
