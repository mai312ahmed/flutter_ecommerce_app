// ignore_for_file: deprecated_member_use
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/core/di/injection.dart';
import 'package:flutter_ecommerce_app/features/address/presentation/cubit/address_cubit.dart';
import 'package:flutter_ecommerce_app/features/orders/presentation/cubit/checkout/checkout_cubit.dart';
import 'package:flutter_ecommerce_app/features/orders/presentation/cubit/order_cubit.dart';
import 'package:flutter_ecommerce_app/features/orders/presentation/widgets/checkout_view_body.dart';
import 'package:flutter_ecommerce_app/features/wallet/presentation/cubit/wallet_cubit.dart';

import 'package:flutter_ecommerce_app/core/widgets/custom_app_bar.dart';

class CheckoutPage extends StatelessWidget {
  const CheckoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => sl<OrderCubit>()),
        BlocProvider(create: (context) => sl<AddressCubit>()..loadAddresses()),
        BlocProvider(create: (context) => sl<CheckoutCubit>()),
        BlocProvider(create: (context) => sl<WalletCubit>()..loadWalletData()),
      ],
      child: const CheckoutView(),
    );
  }
}

class CheckoutView extends StatelessWidget {
  const CheckoutView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: CustomAppBar(title: 'checkout.title'.tr()),
      body: const SafeArea(child: CheckoutViewBody()),
    );
  }
}
