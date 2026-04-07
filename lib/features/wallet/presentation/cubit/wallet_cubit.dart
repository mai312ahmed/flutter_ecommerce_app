import 'package:injectable/injectable.dart';
import '../../../../core/cubit/base_cubit.dart';
import '../../../../core/services/stripe_service.dart';
import '../../../../core/usecase/usecase.dart';
import '../../domain/usecases/get_wallet_balance.dart';
import '../../domain/usecases/get_wallet_transactions.dart';
import '../../domain/usecases/pay_wallet.dart';
import '../../domain/usecases/top_up_wallet.dart';
import 'wallet_state.dart';

@injectable
class WalletCubit extends BaseCubit<WalletState> {
  final GetWalletBalance getWalletBalance;
  final GetWalletTransactions getWalletTransactions;
  final TopUpWallet topUpWallet;
  final PayWallet payWallet;
  final StripeService stripeService;

  WalletCubit({
    required this.getWalletBalance,
    required this.getWalletTransactions,
    required this.topUpWallet,
    required this.payWallet,
    required this.stripeService,
  }) : super(const WalletState());

  Future<void> loadWalletData() async {
    safeEmit(state.copyWith(status: WalletStatus.loading));

    final balanceResult = await getWalletBalance(NoParams());
    final transactionsResult = await getWalletTransactions(NoParams());

    balanceResult.fold(
      (failure) => safeEmit(
        state.copyWith(
          status: WalletStatus.error,
          errorMessage: failure.message,
        ),
      ),
      (balance) async {
        transactionsResult.fold(
          (failure) => safeEmit(
            state.copyWith(
              status: WalletStatus.error,
              errorMessage: failure.message,
            ),
          ),
          (transactions) => safeEmit(
            state.copyWith(
              status: WalletStatus.loaded,
              balance: balance,
              transactions: transactions,
            ),
          ),
        );
      },
    );
  }

  Future<void> topUp(double amount, {String? userId}) async {
    safeEmit(state.copyWith(status: WalletStatus.loading));

    final paymentResult = await stripeService.makePayment(
      amount: amount,
      currency: 'USD',
      metadata: {
        'type': 'wallet_topup',
        if (userId != null) 'user_id': userId,
      },
    );

    if (paymentResult != PaymentResult.success) {
      safeEmit(
        state.copyWith(
          status: WalletStatus.error,
          errorMessage: paymentResult == PaymentResult.cancelled 
              ? 'wallet.payment_cancelled' 
              : 'wallet.payment_failed',
        ),
      );
      return;
    }

    final result = await topUpWallet(TopUpParams(amount: amount));

    result.fold(
      (failure) => safeEmit(
        state.copyWith(
          status: WalletStatus.error,
          errorMessage: failure.message,
        ),
      ),
      (newBalance) {
        loadWalletData();
      },
    );
  }

  Future<void> pay(double amount) async {
    safeEmit(state.copyWith(status: WalletStatus.loading));

    final result = await payWallet(PayParams(amount: amount));

    result.fold(
      (failure) => safeEmit(
        state.copyWith(
          status: WalletStatus.error,
          errorMessage: failure.message,
        ),
      ),
      (newBalance) {
        loadWalletData();
      },
    );
  }
}
