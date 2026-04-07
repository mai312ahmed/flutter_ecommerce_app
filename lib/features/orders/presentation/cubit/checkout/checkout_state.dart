part of 'checkout_cubit.dart';

class CheckoutState extends Equatable {
  final Address? selectedAddress;
  final String paymentMethod;
  final bool isPaymentProcessing;
  final String? errorMessage;
  final bool isSuccess; // To trigger navigation

  const CheckoutState({
    this.selectedAddress,
    this.paymentMethod = 'credit_card',
    this.isPaymentProcessing = false,
    this.errorMessage,
    this.isSuccess = false,
  });

  CheckoutState copyWith({
    Address? selectedAddress,
    String? paymentMethod,
    bool? isPaymentProcessing,
    String? errorMessage,
    bool? isSuccess,
  }) {
    return CheckoutState(
      selectedAddress: selectedAddress ?? this.selectedAddress,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      isPaymentProcessing: isPaymentProcessing ?? this.isPaymentProcessing,
      errorMessage: errorMessage, // Reset error on new state unless provided
      isSuccess: isSuccess ?? this.isSuccess,
    );
  }

  @override
  List<Object?> get props => [
    selectedAddress,
    paymentMethod,
    isPaymentProcessing,
    errorMessage,
    isSuccess,
  ];
}
