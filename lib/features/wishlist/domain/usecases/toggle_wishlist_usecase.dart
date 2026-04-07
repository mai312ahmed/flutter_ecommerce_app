import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../../../../features/products/domain/entities/product.dart';
import '../repositories/wishlist_repository.dart';

@lazySingleton
class ToggleWishlistUseCase implements UseCase<Unit, ToggleWishlistParams> {
  final WishlistRepository repository;

  ToggleWishlistUseCase(this.repository);

  @override
  Future<Either<Failure, Unit>> call(ToggleWishlistParams params) async {
    return await repository.toggleWishlist(params.product);
  }
}

class ToggleWishlistParams extends Equatable {
  final Product product;

  const ToggleWishlistParams({required this.product});

  @override
  List<Object> get props => [product];
}
