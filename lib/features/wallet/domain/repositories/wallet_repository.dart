import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce_app/features/wallet/domain/entities/wallet_transaction.dart';
import '../../../../core/error/failures.dart';

abstract class WalletRepository {
  Future<Either<Failure, double>> getBalance();
  Future<Either<Failure, List<WalletTransaction>>> getTransactions();
  Future<Either<Failure, double>> topUp(double amount);
  Future<Either<Failure, double>> deduct(double amount);
}
