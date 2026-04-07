import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../repositories/wallet_repository.dart';

class PayWallet implements UseCase<double, PayParams> {
  final WalletRepository repository;

  PayWallet(this.repository);

  @override
  Future<Either<Failure, double>> call(PayParams params) async {
    return await repository.deduct(params.amount);
  }
}

class PayParams extends Equatable {
  final double amount;

  const PayParams({required this.amount});

  @override
  List<Object?> get props => [amount];
}
