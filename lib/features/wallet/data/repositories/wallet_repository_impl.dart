import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/wallet_transaction.dart';
import '../../domain/repositories/wallet_repository.dart';
import '../datasources/wallet_local_data_source.dart';
import '../datasources/wallet_remote_data_source.dart';
import '../models/wallet_transaction_model.dart';

@LazySingleton(as: WalletRepository)
class WalletRepositoryImpl implements WalletRepository {
  final WalletLocalDataSource localDataSource;
  final WalletRemoteDataSource remoteDataSource;

  WalletRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
  });

  @override
  Future<Either<Failure, double>> getBalance() async {
    try {
      final balance = await remoteDataSource.getBalance();
      await localDataSource.setBalance(balance);
      return Right(balance);
    } on AppException catch (e) {
      try {
        final balance = await localDataSource.getBalance();
        return Right(balance);
      } catch (_) {
        return Left(_mapExceptionToFailure(e));
      }
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<WalletTransaction>>> getTransactions() async {
    try {
      final transactions = await remoteDataSource.getTransactions();
      await localDataSource.setTransactions(transactions);
      return Right(transactions);
    } on AppException catch (e) {
      try {
        final transactions = await localDataSource.getTransactions();
        return Right(transactions);
      } catch (_) {
        return Left(_mapExceptionToFailure(e));
      }
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, double>> topUp(double amount) async {
    return _performWalletOperation(
      amount: amount,
      type: TransactionType.deposit,
      description: 'Top Up',
      balanceCalculator: (current) => current + amount,
    );
  }

  @override
  Future<Either<Failure, double>> deduct(double amount) async {
    return _performWalletOperation(
      amount: amount,
      type: TransactionType.withdrawal,
      description: 'Purchase Payment',
      balanceCalculator: (current) {
        if (current < amount) {
          throw AppException(message: 'errors.wallet.insufficient_balance');
        }
        return current - amount;
      },
    );
  }

  Future<Either<Failure, double>> _performWalletOperation({
    required double amount,
    required TransactionType type,
    required String description,
    required double Function(double currentBalance) balanceCalculator,
  }) async {
    try {
      final currentBalance = await remoteDataSource.getBalance();
      final newBalance = balanceCalculator(currentBalance);

      final transaction = WalletTransactionModel(
        id: const Uuid().v4(),
        amount: amount,
        date: DateTime.now(),
        typeString: type.name,
        description: description,
      );

      await remoteDataSource.updateBalanceWithTransaction(
        newBalance: newBalance,
        transaction: transaction,
      );

      await localDataSource.setBalance(newBalance);
      await localDataSource.addTransaction(transaction);

      return Right(newBalance);
    } on AppException catch (e) {
      return Left(_mapExceptionToFailure(e));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  Failure _mapExceptionToFailure(AppException exception) {
    if (exception is ServerException) return ServerFailure(exception.message);
    if (exception is NetworkException) return NetworkFailure(exception.message);
    if (exception is AuthException) return AuthFailure(exception.message);
    if (exception is CacheException) return CacheFailure(exception.message);
    return GeneralFailure(exception.message);
  }
}
