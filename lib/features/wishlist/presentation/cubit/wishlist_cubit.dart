import 'package:injectable/injectable.dart';
import '../../../../core/cubit/base_cubit.dart';
import '../../../../core/usecase/usecase.dart';
import '../../../products/domain/entities/product.dart';
import '../../domain/usecases/get_wishlist_usecase.dart';
import '../../domain/usecases/toggle_wishlist_usecase.dart';
import '../../domain/usecases/sync_wishlist_usecase.dart';
import 'package:equatable/equatable.dart';

part 'wishlist_state.dart';

@injectable
class WishlistCubit extends BaseCubit<WishlistState> {
  final GetWishlistUseCase getWishlistUseCase;
  final ToggleWishlistUseCase toggleWishlistUseCase;
  final SyncWishlistUseCase syncWishlistUseCase;

  WishlistCubit({
    required this.getWishlistUseCase,
    required this.toggleWishlistUseCase,
    required this.syncWishlistUseCase,
  }) : super(const WishlistState());

  Future<void> loadWishlist() async {
    safeEmit(state.copyWith(status: WishlistStatus.loading));
    final result = await getWishlistUseCase(const NoParams());
    result.fold(
      (failure) => safeEmit(
        state.copyWith(
          status: WishlistStatus.error,
          errorMessage: failure.message,
        ),
      ),
      (wishlist) => safeEmit(
        state.copyWith(status: WishlistStatus.loaded, wishlist: wishlist),
      ),
    );
  }

  Future<void> syncWishlist() async {
    final result = await syncWishlistUseCase(const NoParams());
    result.fold(
      (failure) => safeEmit(
        state.copyWith(
          status: WishlistStatus.error,
          errorMessage: failure.message,
        ),
      ),
      (_) => loadWishlist(),
    );
  }

  Future<void> toggleWishlist(Product product) async {
    final oldWishlist = List<Product>.from(state.wishlist);
    final isWishlisted = isProductWishlisted(product.id);

    // Optimistic Update
    final newWishlist = List<Product>.from(state.wishlist);
    if (isWishlisted) {
      newWishlist.removeWhere((p) => p.id == product.id);
    } else {
      newWishlist.add(product);
    }
    safeEmit(
      state.copyWith(wishlist: newWishlist, status: WishlistStatus.loaded),
    );

    final result = await toggleWishlistUseCase(
      ToggleWishlistParams(product: product),
    );

    result.fold((failure) {
      safeEmit(
        state.copyWith(
          wishlist: oldWishlist,
          status: WishlistStatus.error,
          errorMessage: failure.message,
        ),
      );
    }, (_) => null);
  }

  bool isProductWishlisted(int productId) {
    return state.wishlist.any((p) => p.id == productId);
  }
}
