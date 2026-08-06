import 'package:hive_flutter/hive_flutter.dart';
import '../services/storage_service.dart';
import '../../features/cart/data/models/cart_item_model.dart';
import '../../features/address/data/models/address_model.dart';
import '../../features/orders/data/models/order_model.dart';
import '../../features/products/data/models/product_model.dart';
import '../../features/notifications/data/models/notification_model.dart';
import 'service_locator.dart';
import 'modules/core_module.dart';
import 'modules/auth_module.dart';
import 'modules/product_module.dart';
import 'modules/cart_module.dart';
import 'modules/order_module.dart';
import 'modules/wishlist_module.dart';
import 'modules/address_module.dart';
import 'modules/wallet_module.dart';
import 'modules/misc_module.dart';
import 'modules/home_module.dart';
import '../bloc/app_bloc.dart';

export 'service_locator.dart';

Future<void> initDependencies() async {
  await initCoreModule();

  initAuthModule();
  initProductModule();
  initCartModule();
  initOrderModule();
  initWishlistModule();
  initAddressModule();
  initWalletModule();
  initMiscModules();
  initHomeModule();

  // AppBloc must be registered last — it depends on services from misc_module
  sl.registerLazySingleton(
    () => AppBloc(
      authRepository: sl(),
      storageService: sl(),
      wishlistRepository: sl(),
      cartRepository: sl(),
      notificationService: sl(),
      productSeedingService: sl(),
    ),
  );
}

Future<void> clearAllLocalData() async {
  final boxesToClear = [
    'cart_box',
    'address_box',
    'wishlist_box',
    'wallet_box',
    'product_cache_box',
    'notifications_box',
  ];

  for (final boxName in boxesToClear) {
    if (sl.isRegistered<Box>(instanceName: boxName)) {
      await sl<Box>(instanceName: boxName).clear();
    } else if (sl.isRegistered<Box<CartItemModel>>(instanceName: boxName)) {
      await sl<Box<CartItemModel>>(instanceName: boxName).clear();
    } else if (sl.isRegistered<Box<AddressModel>>(instanceName: boxName)) {
      await sl<Box<AddressModel>>(instanceName: boxName).clear();
    } else if (sl.isRegistered<Box<OrderModel>>(instanceName: boxName)) {
      await sl<Box<OrderModel>>(instanceName: boxName).clear();
    } else if (sl.isRegistered<Box<ProductModel>>(instanceName: boxName)) {
      await sl<Box<ProductModel>>(instanceName: boxName).clear();
    } else if (sl.isRegistered<Box<NotificationModel>>(instanceName: boxName)) {
      await sl<Box<NotificationModel>>(instanceName: boxName).clear();
    }
  }

  await sl<StorageService>().clearAll();
}
