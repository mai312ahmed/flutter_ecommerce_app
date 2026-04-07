import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/router/app_router.dart';

import 'package:flutter_ecommerce_app/features/onboarding/data/static_onboarding.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/core/bloc/app_bloc.dart';
import 'package:flutter_ecommerce_app/core/bloc/app_event.dart';

import '../widgets/onboarding_content.dart';
import '../widgets/onboarding_controls.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onNext() {
    if (_currentPage < onboardingItems.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _finishOnboarding();
    }
  }

  void _finishOnboarding() {
    context.read<AppBloc>().add(OnboardingCompleted());
    Navigator.of(context).pushReplacementNamed(AppRouter.register);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemCount: onboardingItems.length,
                itemBuilder: (context, index) {
                  return OnboardingContent(item: onboardingItems[index]);
                },
              ),
            ),
            OnboardingControls(
              pageCount: onboardingItems.length,
              currentIndex: _currentPage,
              onSkip: _finishOnboarding,
              onNext: _onNext,
            ),
          ],
        ),
      ),
    );
  }
}
