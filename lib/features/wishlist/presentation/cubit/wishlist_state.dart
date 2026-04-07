part of 'wishlist_cubit.dart';

enum WishlistStatus { initial, loading, loaded, error }

class WishlistState extends Equatable {
  final WishlistStatus status;
  final List<Product> wishlist;
  final String? errorMessage;

  const WishlistState({
    this.status = WishlistStatus.initial,
    this.wishlist = const [],
    this.errorMessage,
  });

  WishlistState copyWith({
    WishlistStatus? status,
    List<Product>? wishlist,
    String? errorMessage,
  }) {
    return WishlistState(
      status: status ?? this.status,
      wishlist: wishlist ?? this.wishlist,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, wishlist, errorMessage];
}
