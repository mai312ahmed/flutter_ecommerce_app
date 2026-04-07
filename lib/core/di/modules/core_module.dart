import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import '../../connectivity/connectivity_cubit.dart';
import '../../connectivity/network_info.dart';
import '../../services/storage_service.dart';
import '../../theme/cubit/theme_cubit.dart';
import '../service_locator.dart';
import '../../../features/address/data/models/address_model.dart';
import '../../../features/cart/data/models/cart_item_model.dart';
import '../../../features/orders/data/models/order_item_model.dart';
import '../../../features/orders/data/models/order_model.dart';
import '../../../features/products/data/models/product_model.dart';
import '../../../features/products/data/models/review_model.dart';
import '../../../features/wallet/data/models/wallet_transaction_model.dart';
import '../../../features/notifications/data/models/notification_model.dart';
import '../../../features/auth/data/models/user_model.dart';
import '../../../features/auth/domain/entities/user.dart';

Future<void> initCoreModule() async {
  _registerAdapters();

  final storageService = HiveStorageService();
  await storageService.init();
  sl.registerLazySingleton<StorageService>(() => storageService);

  await _initBoxes();

  sl.registerLazySingleton<NetworkInfo>(
    () => NetworkInfoImpl(
      connectionChecker: InternetConnectionChecker(),
      connectivity: Connectivity(),
    ),
  );

  sl.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);
  sl.registerLazySingleton<FirebaseFirestore>(() => FirebaseFirestore.instance);
  sl.registerLazySingleton<InternetConnectionChecker>(
    () => InternetConnectionChecker(),
  );
  sl.registerLazySingleton<Connectivity>(() => Connectivity());
  sl.registerLazySingleton<GoogleSignIn>(() => GoogleSignIn());

  sl.registerLazySingleton(() => ThemeCubit(storageService: sl()));
  sl.registerLazySingleton(() => ConnectivityCubit(networkInfo: sl()));
  sl.registerLazySingleton(() => GlobalKey<NavigatorState>());
}

void _registerAdapters() {
  if (!Hive.isAdapterRegistered(0)) {
    Hive.registerAdapter(ProductModelAdapter());
  }
  if (!Hive.isAdapterRegistered(5)) {
    Hive.registerAdapter(ReviewModelAdapter());
  }
  if (!Hive.isAdapterRegistered(1)) {
    Hive.registerAdapter(RatingModelAdapter());
  }
  if (!Hive.isAdapterRegistered(2)) {
    Hive.registerAdapter(CartItemModelAdapter());
  }
  if (!Hive.isAdapterRegistered(3)) {
    Hive.registerAdapter(OrderItemModelAdapter());
  }
  if (!Hive.isAdapterRegistered(4)) {
    Hive.registerAdapter(OrderModelAdapter());
  }
  if (!Hive.isAdapterRegistered(6)) {
    Hive.registerAdapter(AddressModelAdapter());
  }
  if (!Hive.isAdapterRegistered(7)) {
    Hive.registerAdapter(WalletTransactionModelAdapter());
  }
  if (!Hive.isAdapterRegistered(8)) {
    Hive.registerAdapter(NotificationModelAdapter());
  }
  if (!Hive.isAdapterRegistered(9)) {
    Hive.registerAdapter(UserModelAdapter());
  }
  if (!Hive.isAdapterRegistered(10)) {
    Hive.registerAdapter(AuthProviderAdapter());
  }
  if (!Hive.isAdapterRegistered(11)) {
    Hive.registerAdapter(OrderStatusHistoryItemModelAdapter());
  }
}

Future<void> _initBoxes() async {
  final cartBox = await _safeOpenBox<CartItemModel>('cart_box');
  sl.registerLazySingleton<Box<CartItemModel>>(
    () => cartBox,
    instanceName: 'cart_box',
  );

  final addressBox = await _safeOpenBox<AddressModel>('address_box');
  sl.registerLazySingleton<Box<AddressModel>>(
    () => addressBox,
    instanceName: 'address_box',
  );

  final wishlistBox = await _safeOpenBox<ProductModel>('wishlist_box');
  sl.registerLazySingleton<Box<ProductModel>>(
    () => wishlistBox,
    instanceName: 'wishlist_box',
  );

  final productCacheBox = await _safeOpenBox<ProductModel>('product_cache_box');
  sl.registerLazySingleton<Box<ProductModel>>(
    () => productCacheBox,
    instanceName: 'product_cache_box',
  );

  final walletBox = await _safeOpenBox<dynamic>('wallet_box');
  sl.registerLazySingleton<Box>(() => walletBox, instanceName: 'wallet_box');

  final notificationsBox = await _safeOpenBox<NotificationModel>(
    'notifications_box',
  );
  sl.registerLazySingleton<Box<NotificationModel>>(
    () => notificationsBox,
    instanceName: 'notifications_box',
  );
}

Future<Box<T>> _safeOpenBox<T>(String boxName) async {
  try {
    return await Hive.openBox<T>(boxName);
  } catch (e) {
    debugPrint('Error opening $boxName: $e. Recreating...');
    try {
      await Hive.deleteBoxFromDisk(boxName);
    } catch (_) {}
    return await Hive.openBox<T>(boxName);
  }
}
