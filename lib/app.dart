import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_ecommerce_app/core/di/injection.dart';
import 'package:flutter_ecommerce_app/core/router/app_router.dart';
import 'package:flutter_ecommerce_app/core/theme/app_theme.dart';
import 'package:flutter_ecommerce_app/core/theme/cubit/theme_cubit.dart';
import 'package:flutter_ecommerce_app/core/bloc/app_bloc.dart';
import 'package:flutter_ecommerce_app/core/bloc/app_event.dart';
import 'package:flutter_ecommerce_app/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:flutter_ecommerce_app/features/wishlist/presentation/cubit/wishlist_cubit.dart';
import 'package:flutter_ecommerce_app/core/connectivity/connectivity_cubit.dart';
import 'package:flutter_ecommerce_app/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:flutter_ecommerce_app/core/connectivity/connectivity_wrapper.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812), // iPhone 11 Pro size
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(create: (context) => sl<ThemeCubit>()),
            BlocProvider(create: (context) => sl<AppBloc>()..add(AppStarted())),
            BlocProvider(create: (context) => sl<CartCubit>()..loadCart()),
            BlocProvider(
              create: (context) => sl<WishlistCubit>()..loadWishlist(),
            ),
            BlocProvider(create: (context) => sl<ConnectivityCubit>()),
            BlocProvider(
              create: (context) =>
                  sl<NotificationsCubit>()..loadNotifications(),
            ),
          ],
          child: BlocBuilder<ThemeCubit, ThemeState>(
            builder: (context, state) {
              return MaterialApp(
                title: 'ShopHub',
                debugShowCheckedModeBanner: false,
                localizationsDelegates: context.localizationDelegates,
                supportedLocales: context.supportedLocales,
                locale: context.locale,
                theme: AppTheme.lightTheme(context.locale.languageCode),
                darkTheme: AppTheme.darkTheme(context.locale.languageCode),
                themeMode: state.themeMode,
                navigatorKey: sl<GlobalKey<NavigatorState>>(),
                initialRoute: AppRouter.splash,
                onGenerateRoute: AppRouter.generateRoute,
                builder: (context, child) {
                  return ConnectivityWrapper(child: child!);
                },
              );
            },
          ),
        );
      },
    );
  }
}
