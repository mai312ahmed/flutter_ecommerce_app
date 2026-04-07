import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../repositories/wallet_repository.dart';

class GetWalletBalance implements UseCase<double, NoParams> {
  final WalletRepository repository;

  GetWalletBalance(this.repository);

  @override
  Future<Either<Failure, double>> call(NoParams params) async {
    return await repository.getBalance();
  }
}
