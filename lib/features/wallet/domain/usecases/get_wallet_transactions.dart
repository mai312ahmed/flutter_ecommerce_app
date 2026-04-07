import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/wallet_transaction.dart';
import '../repositories/wallet_repository.dart';

class GetWalletTransactions
    implements UseCase<List<WalletTransaction>, NoParams> {
  final WalletRepository repository;

  GetWalletTransactions(this.repository);

  @override
  Future<Either<Failure, List<WalletTransaction>>> call(NoParams params) async {
    return await repository.getTransactions();
  }
}
