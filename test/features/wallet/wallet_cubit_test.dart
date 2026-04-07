import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce_app/core/error/failures.dart';
import 'package:flutter_ecommerce_app/core/usecase/usecase.dart';
import 'package:flutter_ecommerce_app/core/services/stripe_service.dart';
import 'package:flutter_ecommerce_app/features/wallet/domain/entities/wallet_transaction.dart';
import 'package:flutter_ecommerce_app/features/wallet/domain/usecases/get_wallet_balance.dart';
import 'package:flutter_ecommerce_app/features/wallet/domain/usecases/get_wallet_transactions.dart';
import 'package:flutter_ecommerce_app/features/wallet/domain/usecases/pay_wallet.dart';
import 'package:flutter_ecommerce_app/features/wallet/domain/usecases/top_up_wallet.dart';
import 'package:flutter_ecommerce_app/features/wallet/presentation/cubit/wallet_cubit.dart';
import 'package:flutter_ecommerce_app/features/wallet/presentation/cubit/wallet_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockGetWalletBalance extends Mock implements GetWalletBalance {}

class MockGetWalletTransactions extends Mock implements GetWalletTransactions {}

class MockTopUpWallet extends Mock implements TopUpWallet {}

class MockPayWallet extends Mock implements PayWallet {}

class MockStripeService extends Mock implements StripeService {}

final _testTransaction = WalletTransaction(
  id: 'tx-1',
  amount: 50.0,
  date: DateTime(2025, 1, 1),
  type: TransactionType.deposit,
  description: 'Test deposit',
);

void main() {
  late MockGetWalletBalance mockGetBalance;
  late MockGetWalletTransactions mockGetTransactions;
  late MockTopUpWallet mockTopUp;
  late MockPayWallet mockPay;
  late MockStripeService mockStripe;

  setUp(() {
    mockGetBalance = MockGetWalletBalance();
    mockGetTransactions = MockGetWalletTransactions();
    mockTopUp = MockTopUpWallet();
    mockPay = MockPayWallet();
    mockStripe = MockStripeService();

    registerFallbackValue(const NoParams());
    registerFallbackValue(const TopUpParams(amount: 0));
    registerFallbackValue(const PayParams(amount: 0));
  });

  WalletCubit buildCubit() => WalletCubit(
    getWalletBalance: mockGetBalance,
    getWalletTransactions: mockGetTransactions,
    topUpWallet: mockTopUp,
    payWallet: mockPay,
    stripeService: mockStripe,
  );

  group('WalletCubit - loadWalletData', () {
    blocTest<WalletCubit, WalletState>(
      'emits loading then loaded with balance and transactions',
      build: () {
        when(
          () => mockGetBalance(any()),
        ).thenAnswer((_) async => const Right(200.0));
        when(
          () => mockGetTransactions(any()),
        ).thenAnswer((_) async => Right([_testTransaction]));
        return buildCubit();
      },
      act: (cubit) => cubit.loadWalletData(),
      expect: () => [
        isA<WalletState>().having(
          (s) => s.status,
          'status',
          WalletStatus.loading,
        ),
        isA<WalletState>()
            .having((s) => s.status, 'status', WalletStatus.loaded)
            .having((s) => s.balance, 'balance', 200.0)
            .having((s) => s.transactions.length, 'transactions', 1),
      ],
    );

    blocTest<WalletCubit, WalletState>(
      'emits error when balance fetch fails',
      build: () {
        when(
          () => mockGetBalance(any()),
        ).thenAnswer((_) async => Left(CacheFailure()));
        when(
          () => mockGetTransactions(any()),
        ).thenAnswer((_) async => const Right([]));
        return buildCubit();
      },
      act: (cubit) => cubit.loadWalletData(),
      expect: () => [
        isA<WalletState>().having(
          (s) => s.status,
          'status',
          WalletStatus.loading,
        ),
        isA<WalletState>().having(
          (s) => s.status,
          'status',
          WalletStatus.error,
        ),
      ],
    );
  });

  group('WalletCubit - topUp', () {
    blocTest<WalletCubit, WalletState>(
      'calls topUpWallet and reloads after successful Stripe payment',
      build: () {
        when(
          () => mockStripe.makePayment(
            amount: any(named: 'amount'),
            currency: any(named: 'currency'),
          ),
        ).thenAnswer((_) async => PaymentResult.success);
        when(
          () => mockTopUp(any()),
        ).thenAnswer((_) async => const Right(250.0));
        when(
          () => mockGetBalance(any()),
        ).thenAnswer((_) async => const Right(250.0));
        when(
          () => mockGetTransactions(any()),
        ).thenAnswer((_) async => const Right([]));
        return buildCubit();
      },
      act: (cubit) => cubit.topUp(50.0),
      verify: (_) {
        verify(
          () => mockStripe.makePayment(amount: 50.0, currency: 'USD'),
        ).called(1);
        verify(() => mockTopUp(any())).called(1);
      },
    );

    blocTest<WalletCubit, WalletState>(
      'emits error when Stripe payment fails',
      build: () {
        when(
          () => mockStripe.makePayment(
            amount: any(named: 'amount'),
            currency: any(named: 'currency'),
          ),
        ).thenAnswer((_) async => PaymentResult.failure);
        return buildCubit();
      },
      act: (cubit) => cubit.topUp(50.0),
      expect: () => [
        isA<WalletState>().having(
          (s) => s.status,
          'status',
          WalletStatus.loading,
        ),
        isA<WalletState>().having(
          (s) => s.status,
          'status',
          WalletStatus.error,
        ),
      ],
    );
  });

  group('WalletCubit - pay', () {
    blocTest<WalletCubit, WalletState>(
      'calls payWallet and reloads on success',
      build: () {
        when(() => mockPay(any())).thenAnswer((_) async => const Right(150.0));
        when(
          () => mockGetBalance(any()),
        ).thenAnswer((_) async => const Right(150.0));
        when(
          () => mockGetTransactions(any()),
        ).thenAnswer((_) async => const Right([]));
        return buildCubit();
      },
      act: (cubit) => cubit.pay(50.0),
      verify: (_) {
        verify(() => mockPay(any())).called(1);
      },
    );

    blocTest<WalletCubit, WalletState>(
      'emits error when pay fails',
      build: () {
        when(
          () => mockPay(any()),
        ).thenAnswer((_) async => Left(CacheFailure()));
        return buildCubit();
      },
      act: (cubit) => cubit.pay(50.0),
      expect: () => [
        isA<WalletState>().having(
          (s) => s.status,
          'status',
          WalletStatus.loading,
        ),
        isA<WalletState>().having(
          (s) => s.status,
          'status',
          WalletStatus.error,
        ),
      ],
    );
  });
}
