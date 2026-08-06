import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/theme/app_theme.dart';
import 'package:flutter_ecommerce_app/core/utils/extensions.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/core/widgets/app_text.dart';
import 'error_icon.dart';
import 'error_details.dart';
import 'retry_button.dart';

class InitializationErrorApp extends StatelessWidget {
  final Object error;
  final VoidCallback onRetry;

  const InitializationErrorApp({
    super.key,
    required this.error,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return EasyLocalization(
      supportedLocales: const [Locale('ar'), Locale('en')],
      path: 'assets/translations',
      fallbackLocale: const Locale('ar'),
      startLocale: const Locale('ar'),
      child: Builder(
        builder: (context) {
          final isDark = MediaQuery.platformBrightnessOf(context) == Brightness.dark;
          final lang = context.locale.languageCode;
          final theme = isDark ? AppTheme.darkTheme(lang) : AppTheme.lightTheme(lang);

          return MaterialApp(
            debugShowCheckedModeBanner: false,
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            locale: context.locale,
            theme: theme,
            home: Scaffold(
              body: Builder(
                builder: (context) {
                  return Container(
                    width: double.infinity,
                    padding: ResponsiveHelper.padding(horizontal: 32),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          context.colors.errorContainer.withValues(alpha: 0.2),
                          context.colors.surface,
                        ],
                      ),
                    ),
                    child: SafeArea(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const ErrorIcon(),
                          SizedBox(height: ResponsiveHelper.height(32)),
                          AppText.h1(
                            context.tr('initialization.failed_title'),
                            textAlign: TextAlign.center,
                            fontWeight: FontWeight.w900,
                          ),
                          SizedBox(height: ResponsiveHelper.height(16)),
                          AppText.body(
                            context.tr('initialization.failed_subtitle'),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: ResponsiveHelper.height(24)),
                          ErrorDetails(error: error),
                          SizedBox(height: ResponsiveHelper.height(48)),
                          RetryButton(onRetry: onRetry),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
