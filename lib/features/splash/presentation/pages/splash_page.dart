import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/core/router/app_router.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/core/bloc/app_bloc.dart';
import 'package:flutter_ecommerce_app/features/splash/presentation/widgets/splash_loading_indicator.dart';
import 'package:flutter_ecommerce_app/features/splash/presentation/widgets/splash_tagline.dart';
import 'package:flutter_ecommerce_app/features/splash/presentation/widgets/splash_title.dart';
import '../widgets/splash_widgets.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  late DateTime _startTime;

  @override
  void initState() {
    super.initState();
    _startTime = DateTime.now();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.6, curve: Curves.easeIn),
      ),
    );
    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.2, 1.0, curve: Curves.easeOutBack),
      ),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _navigateToNext(AppState state) {
    final elapsed = DateTime.now().difference(_startTime);
    final remainingTime = const Duration(seconds: 2) - elapsed;
    Future.delayed(
      remainingTime.isNegative ? Duration.zero : remainingTime,
      () {
        if (!mounted) return;
        if (state.isFirstTime) {
          Navigator.of(context).pushReplacementNamed(AppRouter.onboarding);
        } else if (state.status == AppStatus.authenticated) {
          Navigator.of(context).pushReplacementNamed(AppRouter.home);
        } else if (state.status == AppStatus.unauthenticated) {
          Navigator.of(context).pushReplacementNamed(AppRouter.login);
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: BlocListener<AppBloc, AppState>(
        listenWhen: (prev, curr) =>
            curr.status != AppStatus.initial &&
            curr.status != AppStatus.loading,
        listener: (context, state) => _navigateToNext(state),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [theme.primaryColor, theme.colorScheme.secondary],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SplashLogo(fade: _fadeAnimation, scale: _scaleAnimation),
                SizedBox(height: ResponsiveHelper.height(32, min: 24, max: 48)),
                SplashTitle(animation: _fadeAnimation),
                SizedBox(height: ResponsiveHelper.height(8, min: 6, max: 12)),
                SplashTagline(animation: _fadeAnimation),
                SizedBox(height: ResponsiveHelper.height(48, min: 32, max: 64)),
                SplashLoadingIndicator(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
