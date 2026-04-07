import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/features/wishlist/presentation/cubit/wishlist_cubit.dart';
import 'empty_wishlist_widget.dart';
import 'wishlist_grid.dart';
import 'wishlist_error_widget.dart';
import 'wishlist_loading_widget.dart';

class WishlistViewBody extends StatelessWidget {
  const WishlistViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WishlistCubit, WishlistState>(
      builder: (context, state) {
        switch (state.status) {
          case WishlistStatus.initial:
            return const SizedBox.shrink();
          case WishlistStatus.loading:
            return const WishlistLoadingWidget();
          case WishlistStatus.error:
            return WishlistErrorWidget(errorMessage: state.errorMessage);
          case WishlistStatus.loaded:
            if (state.wishlist.isEmpty) {
              return const EmptyWishlistWidget();
            }
            return WishlistGrid(products: state.wishlist);
        }
      },
    );
  }
}
