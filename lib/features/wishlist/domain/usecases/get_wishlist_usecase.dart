import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../../../../features/products/domain/entities/product.dart';
import '../repositories/wishlist_repository.dart';

@lazySingleton
class GetWishlistUseCase implements UseCase<List<Product>, NoParams> {
  final WishlistRepository repository;

  GetWishlistUseCase(this.repository);

  @override
  Future<Either<Failure, List<Product>>> call(NoParams params) async {
    return await repository.getWishlist();
  }
}
