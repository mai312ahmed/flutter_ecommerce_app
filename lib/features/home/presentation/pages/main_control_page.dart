import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/core/router/app_router.dart';
import 'package:flutter_ecommerce_app/features/categories/presentation/pages/categories_page.dart';
import 'package:flutter_ecommerce_app/features/home/presentation/pages/home_page.dart';
import 'package:flutter_ecommerce_app/features/home/presentation/widgets/main_bottom_navigation.dart';
import 'package:flutter_ecommerce_app/features/orders/presentation/pages/orders_page.dart';
import 'package:flutter_ecommerce_app/features/profile/presentation/pages/profile_page.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/core/di/injection.dart';
import '../cubit/home_cubit.dart';
import '../cubit/home_state.dart';

class MainControlPage extends StatelessWidget {
  const MainControlPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<HomeCubit>()..fetchBanners(),
      child: const MainControlView(),
    );
  }
}

class MainControlView extends StatefulWidget {
  const MainControlView({super.key});

  @override
  State<MainControlView> createState() => _MainControlViewState();
}

class _MainControlViewState extends State<MainControlView> {
  DateTime? _lastPressedAt;

  final List<Widget> _pages = const [
    HomePage(),
    CategoriesPage(),
    OrdersPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, result) async {
            if (didPop) return;

            final homeCubit = context.read<HomeCubit>();

            // If not on the first tab, go to the first tab
            if (state.currentIndex != 0) {
              homeCubit.changePage(0);
              return;
            }

            // If on the first tab, implement double-press to exit
            final now = DateTime.now();
            final isLongTimeSinceLastPress =
                _lastPressedAt == null ||
                now.difference(_lastPressedAt!) > const Duration(seconds: 2);

            if (isLongTimeSinceLastPress) {
              _lastPressedAt = now;
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('common.press_back_again'.tr()),
                  duration: const Duration(seconds: 2),
                  behavior: SnackBarBehavior.floating,
                ),
              );
              return;
            }

            // If we are here, it's a double press within 2 seconds
            SystemNavigator.pop();
          },
          child: Scaffold(
            extendBody: true,
            body: IndexedStack(index: state.currentIndex, children: _pages),
            floatingActionButton: SizedBox(
              width: ResponsiveHelper.radius(56),
              height: ResponsiveHelper.radius(56),
              child: FloatingActionButton(
                shape: const CircleBorder(),
                onPressed: () {
                  Navigator.pushNamed(context, AppRouter.cart);
                },
                backgroundColor: Theme.of(context).colorScheme.primary,
                child: Icon(
                  Icons.shopping_cart,
                  color: Theme.of(context).colorScheme.onPrimary,
                  size: ResponsiveHelper.radius(28),
                ),
              ),
            ),
            floatingActionButtonLocation:
                FloatingActionButtonLocation.centerDocked,
            bottomNavigationBar: MainBottomNavigation(
              currentIndex: state.currentIndex,
            ),
          ),
        );
      },
    );
  }
}
