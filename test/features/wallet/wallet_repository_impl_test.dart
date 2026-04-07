import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce_app/core/error/exceptions.dart';
import 'package:flutter_ecommerce_app/features/wallet/data/datasources/wallet_local_data_source.dart';
import 'package:flutter_ecommerce_app/features/wallet/data/datasources/wallet_remote_data_source.dart';
import 'package:flutter_ecommerce_app/features/wallet/data/models/wallet_transaction_model.dart';
import 'package:flutter_ecommerce_app/features/wallet/data/repositories/wallet_repository_impl.dart';
import 'package:flutter_ecommerce_app/features/wallet/domain/entities/wallet_transaction.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockLocalDataSource extends Mock implements WalletLocalDataSource {}

class MockRemoteDataSource extends Mock implements WalletRemoteDataSource {}

void main() {
  late WalletRepositoryImpl repository;
  late MockLocalDataSource mockLocalDataSource;
  late MockRemoteDataSource mockRemoteDataSource;

  final tTransactionModel = WalletTransactionModel(
    id: 'tx-123',
    amount: 100.0,
    date: DateTime(2025, 1, 1),
    typeString: TransactionType.deposit.name,
    description: 'Test Deposit',
  );

  setUp(() {
    mockLocalDataSource = MockLocalDataSource();
    mockRemoteDataSource = MockRemoteDataSource();
    repository = WalletRepositoryImpl(
      localDataSource: mockLocalDataSource,
      remoteDataSource: mockRemoteDataSource,
    );

    registerFallbackValue(tTransactionModel);
  });

  group('getBalance', () {
    test(
      'should return remote balance and sync local when remote is successful',
      () async {
        // Arrange
        when(
          () => mockRemoteDataSource.getBalance(),
        ).thenAnswer((_) async => 250.0);
        when(
          () => mockLocalDataSource.setBalance(any()),
        ).thenAnswer((_) async => {});

        // Act
        final result = await repository.getBalance();

        // Assert
        expect(result, const Right(250.0));
        verify(() => mockRemoteDataSource.getBalance()).called(1);
        verify(() => mockLocalDataSource.setBalance(250.0)).called(1);
      },
    );

    test(
      'should return local balance when remote fails (AppException)',
      () async {
        // Arrange
        when(
          () => mockRemoteDataSource.getBalance(),
        ).thenThrow(AppException(message: 'Remote Error'));
        when(
          () => mockLocalDataSource.getBalance(),
        ).thenAnswer((_) async => 150.0);

        // Act
        final result = await repository.getBalance();

        // Assert
        expect(result, const Right(150.0));
        verify(() => mockRemoteDataSource.getBalance()).called(1);
        verify(() => mockLocalDataSource.getBalance()).called(1);
      },
    );
  });

  group('topUp', () {
    test('should perform atomic remote update and then sync local', () async {
      // Arrange
      when(
        () => mockRemoteDataSource.getBalance(),
      ).thenAnswer((_) async => 100.0);
      when(
        () => mockRemoteDataSource.updateBalanceWithTransaction(
          newBalance: any(named: 'newBalance'),
          transaction: any(named: 'transaction'),
        ),
      ).thenAnswer((_) async => {});
      when(
        () => mockLocalDataSource.setBalance(any()),
      ).thenAnswer((_) async => {});
      when(
        () => mockLocalDataSource.addTransaction(any()),
      ).thenAnswer((_) async => {});

      // Act
      final result = await repository.topUp(50.0);

      // Assert
      expect(result, const Right(150.0));
      verify(() => mockRemoteDataSource.getBalance()).called(1);
      verify(
        () => mockRemoteDataSource.updateBalanceWithTransaction(
          newBalance: 150.0,
          transaction: any(named: 'transaction'),
        ),
      ).called(1);
      verify(() => mockLocalDataSource.setBalance(150.0)).called(1);
      verify(() => mockLocalDataSource.addTransaction(any())).called(1);
    });
  });

  group('deduct', () {
    test(
      'should return insufficient balance failure when remote balance is low',
      () async {
        // Arrange
        when(
          () => mockRemoteDataSource.getBalance(),
        ).thenAnswer((_) async => 20.0);

        // Act
        final result = await repository.deduct(50.0);

        // Assert
        expect(result.isLeft(), true);
        result.fold(
          (failure) =>
              expect(failure.message, 'errors.wallet.insufficient_balance'),
          (_) => fail('Should return failure'),
        );
      },
    );

    test(
      'should perform atomic remote deduct and sync local when balance is enough',
      () async {
        // Arrange
        when(
          () => mockRemoteDataSource.getBalance(),
        ).thenAnswer((_) async => 200.0);
        when(
          () => mockRemoteDataSource.updateBalanceWithTransaction(
            newBalance: any(named: 'newBalance'),
            transaction: any(named: 'transaction'),
          ),
        ).thenAnswer((_) async => {});
        when(
          () => mockLocalDataSource.setBalance(any()),
        ).thenAnswer((_) async => {});
        when(
          () => mockLocalDataSource.addTransaction(any()),
        ).thenAnswer((_) async => {});

        // Act
        final result = await repository.deduct(50.0);

        // Assert
        expect(result, const Right(150.0));
        verify(
          () => mockRemoteDataSource.updateBalanceWithTransaction(
            newBalance: 150.0,
            transaction: any(named: 'transaction'),
          ),
        ).called(1);
      },
    );
  });
}
