import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../repositories/wishlist_repository.dart';

@lazySingleton
class IsWishlistedUseCase implements UseCase<bool, IsWishlistedParams> {
  final WishlistRepository repository;

  IsWishlistedUseCase(this.repository);

  @override
  Future<Either<Failure, bool>> call(IsWishlistedParams params) async {
    return await repository.isWishlisted(params.productId);
  }
}

class IsWishlistedParams extends Equatable {
  final int productId;

  const IsWishlistedParams({required this.productId});

  @override
  List<Object> get props => [productId];
}
