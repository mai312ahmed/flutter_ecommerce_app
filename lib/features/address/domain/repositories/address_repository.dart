import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce_app/core/error/failures.dart';
import 'package:flutter_ecommerce_app/features/address/domain/entities/address.dart';

abstract class AddressRepository {
  Future<Either<Failure, List<Address>>> getAddresses();
  Future<Either<Failure, Unit>> addAddress(Address address);
  Future<Either<Failure, Unit>> updateAddress(Address address);
  Future<Either<Failure, Unit>> deleteAddress(String id);
  Future<Either<Failure, Unit>> setDefaultAddress(String id);
}
