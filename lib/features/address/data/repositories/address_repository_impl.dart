import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce_app/core/error/exceptions.dart';
import 'package:flutter_ecommerce_app/core/error/failures.dart';
import 'package:flutter_ecommerce_app/features/address/data/datasources/address_local_data_source.dart';
import 'package:flutter_ecommerce_app/features/address/data/models/address_model.dart';
import 'package:flutter_ecommerce_app/features/address/domain/entities/address.dart';
import 'package:flutter_ecommerce_app/features/address/domain/repositories/address_repository.dart';
import 'package:flutter_ecommerce_app/features/address/data/datasources/address_remote_data_source.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AddressRepository)
class AddressRepositoryImpl implements AddressRepository {
  final AddressLocalDataSource localDataSource;
  final AddressRemoteDataSource remoteDataSource;

  AddressRepositoryImpl(this.localDataSource, this.remoteDataSource);

  @override
  Future<Either<Failure, List<Address>>> getAddresses() async {
    try {
      final remoteAddresses = await remoteDataSource.getAddresses();

      await localDataSource.saveAllAddresses(remoteAddresses);

      return Right(remoteAddresses);
    } catch (e) {
      try {
        final localAddresses = await localDataSource.getAddresses();
        return Right(localAddresses);
      } on CacheException {
        return Left(CacheFailure());
      } catch (_) {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, Unit>> addAddress(Address address) async {
    try {
      final model = AddressModel.fromEntity(address);
      await remoteDataSource.addAddress(model);
      await localDataSource.addAddress(model);
      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> updateAddress(Address address) async {
    try {
      final model = AddressModel.fromEntity(address);
      await remoteDataSource.updateAddress(model);
      await localDataSource.updateAddress(model);
      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteAddress(String id) async {
    try {
      await remoteDataSource.deleteAddress(id);
      await localDataSource.deleteAddress(id);
      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> setDefaultAddress(String id) async {
    try {
      await remoteDataSource.setDefaultAddress(id);
      await localDataSource.setDefaultAddress(id);
      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
