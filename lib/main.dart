import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/app.dart';
import 'package:flutter_ecommerce_app/core/services/app_initializer.dart';
import 'package:flutter_ecommerce_app/core/widgets/initialization/initialization_error_app.dart';

void main() async {
  try {
    WidgetsFlutterBinding.ensureInitialized();
    await AppInitializer.init();

    runApp(
      EasyLocalization(
        supportedLocales: const [Locale('ar'), Locale('en')],
        path: 'assets/translations',
        fallbackLocale: const Locale('ar'),
        startLocale: const Locale('ar'),
        child: const MyApp(),
      ),
    );
  } catch (e, stackTrace) {
    // for development only
    debugPrint('FATAL ERROR DURING INIT: $e');
    debugPrint(stackTrace.toString());
    runApp(InitializationErrorApp(error: e, onRetry: () => main()));
  }
}
