import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/core/bloc/app_bloc.dart';
import 'package:flutter_ecommerce_app/core/di/injection.dart';
import 'package:flutter_ecommerce_app/features/coupons/presentation/cubit/coupon_cubit.dart';
import 'package:flutter_ecommerce_app/features/home/presentation/widgets/home_banners.dart';
import 'package:flutter_ecommerce_app/features/home/presentation/widgets/home_coupons.dart';
import 'package:flutter_ecommerce_app/features/products/presentation/cubit/product_cubit.dart';
import 'package:flutter_ecommerce_app/features/home/presentation/cubit/home_cubit.dart';
import 'package:flutter_ecommerce_app/features/products/presentation/pages/products_page.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => sl<ProductCubit>()),
        BlocProvider(
          create: (context) =>
              sl<CouponCubit>()
                ..loadCoupons(context.read<AppBloc>().state.user?.id),
        ),
        BlocProvider(create: (context) => sl<HomeCubit>()..fetchBanners()),
      ],
      child: const ProductsPage(
        showAppBar: false,
        headerSlivers: [
          SliverToBoxAdapter(child: HomeBanners()),
          HomeCoupons(),
        ],
      ),
    );
  }
}
