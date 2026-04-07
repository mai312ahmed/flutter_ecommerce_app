import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce_app/core/error/failures.dart';
import 'package:flutter_ecommerce_app/core/usecase/usecase.dart';
import 'package:flutter_ecommerce_app/features/address/domain/repositories/address_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class SetDefaultAddressUseCase implements UseCase<Unit, String> {
  final AddressRepository repository;

  SetDefaultAddressUseCase(this.repository);

  @override
  Future<Either<Failure, Unit>> call(String params) async {
    return await repository.setDefaultAddress(params);
  }
}
