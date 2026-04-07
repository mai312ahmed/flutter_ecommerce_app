import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/config/app_config.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:injectable/injectable.dart';

enum PaymentResult { success, failure, cancelled }

@lazySingleton
class StripeService {
  final Dio _dio = Dio();

  StripeService();

  Future<PaymentResult> makePayment({
    required double amount,
    String currency = 'USD',
    Map<String, String>? metadata,
  }) async {
    if (kIsWeb || (!Platform.isAndroid && !Platform.isIOS)) {
      debugPrint(
        'StripeService: Windows/Web detected. Mocking successful payment.',
      );
      await Future.delayed(const Duration(seconds: 2));
      return PaymentResult.success;
    }

    if (AppConfig.stripePublishableKey.isEmpty) {
      debugPrint(
        'StripeService: Stripe not initialized - missing publishable key',
      );
      return PaymentResult.failure;
    }

    try {
      final clientSecret = await _createPaymentIntent(
        amount,
        currency,
        metadata,
      );
      if (clientSecret == null) {
        debugPrint('StripeService: Failed to retrieve clientSecret');
        return PaymentResult.failure;
      }

      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: clientSecret,
          merchantDisplayName: 'Spendly Store',
          style: ThemeMode.system,
          appearance: const PaymentSheetAppearance(
            colors: PaymentSheetAppearanceColors(primary: Color(0xFF673AB7)),
          ),
        ),
      );

      await Stripe.instance.presentPaymentSheet();
      return PaymentResult.success;
    } catch (e) {
      if (e is StripeException) {
        if (e.error.code == FailureCode.Canceled) {
          debugPrint('Stripe Error: Payment cancelled by user');
          return PaymentResult.cancelled;
        }
        debugPrint('Stripe Error: ${e.error.localizedMessage}');
      } else {
        debugPrint('Error: $e');
      }
      return PaymentResult.failure;
    }
  }

  Future<String?> _createPaymentIntent(
    double amount,
    String currency,
    Map<String, String>? metadata,
  ) async {
    try {
      // Stripe expects amounts in cents (e.g., $10.99 = 1099)
      final amountInCents = (amount * 100).round().toString();

      final Map<String, dynamic> body = {
        'amount': amountInCents,
        'currency': currency.toLowerCase(),
        'payment_method_types[]': 'card',
      };

      // Add metadata if provided
      if (metadata != null) {
        metadata.forEach((key, value) {
          body['metadata[$key]'] = value;
        });
      }

      final response = await _dio.post(
        'https://api.stripe.com/v1/payment_intents',
        options: Options(
          headers: {
            'Authorization': 'Bearer ${AppConfig.stripeSecretKey}',
            'Content-Type': 'application/x-www-form-urlencoded',
          },
        ),
        data: body,
      );

      return response.data['client_secret'];
    } catch (e) {
      debugPrint('Failed to create PaymentIntent: $e');
      return null;
    }
  }
}
