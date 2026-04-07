import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../repositories/wishlist_repository.dart';

@injectable
class SyncWishlistUseCase implements UseCase<Unit, NoParams> {
  final WishlistRepository repository;

  SyncWishlistUseCase(this.repository);

  @override
  Future<Either<Failure, Unit>> call(NoParams params) async {
    return await repository.syncWishlist();
  }
}
