import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/features/auth/presentation/login/pages/login_page.dart';
import 'package:flutter_ecommerce_app/features/auth/presentation/register/pages/register_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/core/di/injection.dart';
import 'package:flutter_ecommerce_app/features/products/presentation/cubit/product_cubit.dart';
import 'package:flutter_ecommerce_app/features/products/presentation/pages/category_products_page.dart';
import 'package:flutter_ecommerce_app/features/cart/presentation/pages/cart_page.dart';
import 'package:flutter_ecommerce_app/features/home/presentation/pages/main_control_page.dart';
import 'package:flutter_ecommerce_app/features/orders/presentation/pages/checkout_page.dart';
import 'package:flutter_ecommerce_app/features/orders/presentation/pages/order_success_page.dart';
import 'package:flutter_ecommerce_app/features/orders/presentation/pages/orders_page.dart';
import 'package:flutter_ecommerce_app/features/products/presentation/pages/search_page.dart';
import 'package:flutter_ecommerce_app/features/splash/presentation/pages/splash_page.dart';
import 'package:flutter_ecommerce_app/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:flutter_ecommerce_app/features/orders/presentation/pages/order_tracking_page.dart';
import 'package:flutter_ecommerce_app/features/orders/presentation/pages/order_details_page.dart';
import 'package:flutter_ecommerce_app/features/categories/presentation/pages/categories_page.dart';
import 'package:flutter_ecommerce_app/features/orders/domain/entities/order.dart';
import 'package:flutter_ecommerce_app/features/wishlist/presentation/pages/wishlist_page.dart';
import 'package:flutter_ecommerce_app/features/products/presentation/pages/product_details_page.dart';
import 'package:flutter_ecommerce_app/features/products/presentation/pages/products_page.dart';
import 'package:flutter_ecommerce_app/features/products/domain/entities/product.dart';
import 'package:flutter_ecommerce_app/features/address/presentation/pages/address_list_page.dart';
import 'package:flutter_ecommerce_app/features/address/presentation/pages/add_address_page.dart';
import 'package:flutter_ecommerce_app/features/profile/presentation/pages/edit_profile_page.dart';
import 'package:flutter_ecommerce_app/features/profile/presentation/pages/change_password_page.dart';
import 'package:flutter_ecommerce_app/features/profile/presentation/pages/help_center_page.dart';
import 'package:flutter_ecommerce_app/features/profile/presentation/pages/settings_page.dart';
import 'package:flutter_ecommerce_app/features/wallet/presentation/pages/wallet_page.dart';
import 'package:flutter_ecommerce_app/features/notifications/presentation/pages/notifications_page.dart';
import 'package:flutter_ecommerce_app/features/chat/presentation/pages/chat_page.dart';
import 'package:flutter_ecommerce_app/features/coupons/presentation/pages/coupons_page.dart';

class AppRouter {
  static const String splash = '/';
  static const String onboarding = '/onboarding';

  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';

  static const String home = '/home';
  static const String products = '/products';
  static const String productDetails = '/product-details';
  static const String cart = '/cart';
  static const String checkout = '/checkout';
  static const String orderConfirmation = '/order-confirmation';
  static const String orders = '/orders';
  static const String orderDetails = '/order-details';

  static const String profile = '/profile';
  static const String editProfile = '/edit-profile';
  static const String changePassword = '/change-password';
  static const String helpCenter = '/help-center';
  static const String addresses = '/addresses';
  static const String addAddress = '/add-address';
  static const String settings = '/settings';
  static const String wallet = '/wallet';
  static const String notifications = '/notifications';

  static const String search = '/search';
  static const String favorites = '/favorites';
  static const String orderTracking = '/order-tracking';
  static const String categoryProducts = '/category-products';
  static const String categories = '/categories';
  static const String chat = '/chat';
  static const String coupons = '/coupons';

  static Route? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRouter.splash:
        return MaterialPageRoute(builder: (_) => const SplashPage());
      case AppRouter.onboarding:
        return MaterialPageRoute(builder: (_) => const OnboardingPage());
      case AppRouter.login:
        return MaterialPageRoute(builder: (_) => const LoginPage());
      case AppRouter.register:
        return MaterialPageRoute(builder: (_) => const RegisterPage());
      case AppRouter.home:
        return MaterialPageRoute(builder: (_) => const MainControlPage());
      case AppRouter.products:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => sl<ProductCubit>(),
            child: const ProductsPage(),
          ),
        );
      case AppRouter.cart:
        return MaterialPageRoute(builder: (_) => const CartPage());
      case AppRouter.checkout:
        return MaterialPageRoute(builder: (_) => const CheckoutPage());
      case AppRouter.orderConfirmation:
        return MaterialPageRoute(builder: (_) => const OrderSuccessPage());
      case AppRouter.orders:
        return MaterialPageRoute(builder: (_) => const OrdersPage());
      case AppRouter.search:
        return MaterialPageRoute(builder: (_) => const SearchPage());
      case AppRouter.favorites:
        return MaterialPageRoute(builder: (_) => const WishlistPage());
      case AppRouter.productDetails:
        if (settings.arguments is Product) {
          final product = settings.arguments as Product;
          return MaterialPageRoute(
            builder: (_) => ProductDetailsPage(product: product),
          );
        } else if (settings.arguments is int) {
          final productId = settings.arguments as int;
          return MaterialPageRoute(
            builder: (_) => ProductDetailsPage(productId: productId),
          );
        }
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('Invalid product arguments')),
          ),
        );

      case AppRouter.orderTracking:
        final order = settings.arguments as Order;
        return MaterialPageRoute(
          builder: (_) => OrderTrackingPage(order: order),
        );

      case AppRouter.orderDetails:
        final order = settings.arguments as Order;
        return MaterialPageRoute(
          builder: (_) => OrderDetailsPage(order: order),
        );

      case AppRouter.categories:
        final initialIndex = settings.arguments as int? ?? 0;
        return MaterialPageRoute(
          builder: (_) => CategoriesPage(initialIndex: initialIndex),
        );

      case AppRouter.categoryProducts:
        final args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (_) => CategoryProductsPage(
            parentCategoryName: args['parentCategoryName'] as String,
            subcategories: args['subcategories'] as List<dynamic>,
            initialSubcategoryIndex: args['initialSubcategoryIndex'] as int,
          ),
        );

      case AppRouter.addresses:
        final isSelectionMode = settings.arguments as bool? ?? false;
        return MaterialPageRoute(
          builder: (_) => AddressListPage(isSelectionMode: isSelectionMode),
        );

      case AppRouter.addAddress:
        return MaterialPageRoute(builder: (_) => AddAddressPage());

      case AppRouter.editProfile:
        return MaterialPageRoute(builder: (_) => const EditProfilePage());

      case AppRouter.changePassword:
        return MaterialPageRoute(builder: (_) => const ChangePasswordPage());

      case AppRouter.helpCenter:
        return MaterialPageRoute(builder: (_) => const HelpCenterPage());

      case AppRouter.settings:
        return MaterialPageRoute(builder: (_) => const SettingsPage());

      case AppRouter.wallet:
        return MaterialPageRoute(builder: (_) => const WalletPage());
      case AppRouter.chat:
        return MaterialPageRoute(builder: (_) => const ChatPage());
      case AppRouter.notifications:
        return MaterialPageRoute(builder: (_) => const NotificationsPage());
      case AppRouter.coupons:
        return MaterialPageRoute(builder: (_) => const CouponsPage());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
