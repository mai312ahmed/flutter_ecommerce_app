import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/core/helpers/helper_method.dart';
import 'package:flutter_ecommerce_app/core/widgets/custom_app_bar.dart';
import 'package:flutter_ecommerce_app/core/di/injection.dart';
import 'package:flutter_ecommerce_app/features/wishlist/presentation/cubit/wishlist_cubit.dart';
import 'package:flutter_ecommerce_app/features/wishlist/presentation/widgets/wishlist_view_body.dart';

class WishlistPage extends StatelessWidget {
  const WishlistPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: CustomAppBar(title: 'wishlist.title'.tr()),
      body: BlocProvider(
        create: (context) => sl<WishlistCubit>()..loadWishlist(),
        child: BlocListener<WishlistCubit, WishlistState>(
          listener: (context, state) {
            if (state.status == WishlistStatus.error) {
              HelperMethod.showSnackBar(
                context,
                state.errorMessage ?? 'errors.general_error'.tr(),
                type: SnackBarType.error,
              );
            }
          },
          child: const SafeArea(child: WishlistViewBody()),
        ),
      ),
    );
  }
}
