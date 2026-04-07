import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_ecommerce_app/core/config/app_config.dart';
import 'package:flutter_ecommerce_app/core/di/injection.dart';
import 'package:flutter_ecommerce_app/core/services/notification_service.dart';
import 'package:flutter_ecommerce_app/core/services/product_seeding_service.dart';
import 'package:flutter_ecommerce_app/firebase_options.dart';
import 'package:flutter_stripe/flutter_stripe.dart';

class AppInitializer {
  static Future<void> init() async {
    WidgetsFlutterBinding.ensureInitialized();
    await dotenv.load();

    await EasyLocalization.ensureInitialized();
    await _initFirebase();
    _initStripe();
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    debugPrint('Step: Initializing Dependencies...');
    await initDependencies();
    debugPrint('Step: Dependencies Initialized.');

    debugPrint('Step: Initializing Notifications...');
    await _initNotifications();
    debugPrint('Step: Notifications Initialized.');

    debugPrint('Step: App Initialized. Starting background seeding...');
    _seedData();
  }

  static Future<void> _initFirebase() async {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  }

  static void _initStripe() {
    if (AppConfig.stripePublishableKey.isEmpty) {
      debugPrint(
        '?? Stripe Publishable Key is missing. Payments will not work.',
      );
      return;
    }
    Stripe.publishableKey = AppConfig.stripePublishableKey;

    try {
      if (!kIsWeb &&
          (defaultTargetPlatform == TargetPlatform.android ||
              defaultTargetPlatform == TargetPlatform.iOS)) {
        Stripe.instance.applySettings();
      }
    } catch (e) {
      debugPrint('Stripe initialization failed: $e');
    }
  }

  static Future<void> _initNotifications() async {
    try {
      await sl<NotificationService>().initialize();
    } catch (e) {
      debugPrint('Notification initialization warning: $e');
    }
  }

  static Future<void> _seedData() async {
    try {
      final seedingService = sl<ProductSeedingService>();
      seedingService.seedAll().catchError((e) {
        debugPrint('Seeding warning: $e');
      });
    } catch (e) {
      debugPrint('Seeding service not found: $e');
    }
  }
}
