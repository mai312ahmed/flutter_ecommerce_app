import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConfig {
  static const String appName = 'ShopHub';
  static const String appVersion = '1.0.0';

  static String get stripePublishableKey =>
      dotenv.env['STRIPE_PUBLISHABLE_KEY'] ?? '';

  static String get stripeSecretKey => dotenv.env['STRIPE_SECRET_KEY'] ?? '';
}
