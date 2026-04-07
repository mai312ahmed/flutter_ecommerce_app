import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../repositories/wallet_repository.dart';

class TopUpWallet implements UseCase<double, TopUpParams> {
  final WalletRepository repository;

  TopUpWallet(this.repository);

  @override
  Future<Either<Failure, double>> call(TopUpParams params) async {
    return await repository.topUp(params.amount);
  }
}

class TopUpParams extends Equatable {
  final double amount;

  const TopUpParams({required this.amount});

  @override
  List<Object?> get props => [amount];
}
