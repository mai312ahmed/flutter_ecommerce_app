import '../../../../features/chat/data/datasources/chat_remote_data_source.dart';
import '../../../../features/chat/data/datasources/chat_firestore_data_source.dart';
import '../../../../features/chat/data/repositories/chat_repository_impl.dart';
import '../../../../features/chat/domain/repositories/chat_repository.dart';
import '../../../../features/chat/presentation/cubit/chat_cubit.dart';
import '../../../../features/coupons/data/datasources/coupon_firestore_data_source.dart';
import '../../../../features/coupons/data/datasources/coupon_remote_data_source.dart';
import '../../../../features/coupons/data/repositories/coupon_repository_impl.dart';
import '../../../../features/coupons/domain/repositories/coupon_repository.dart';
import '../../../../features/coupons/domain/usecases/get_coupons.dart';
import '../../../../features/coupons/domain/usecases/mark_coupon_as_used.dart';
import '../../../../features/coupons/presentation/cubit/coupon_cubit.dart';
import '../../../../features/notifications/presentation/cubit/notifications_cubit.dart';
import '../../../../features/profile/presentation/cubit/profile_cubit.dart';
import '../../services/notification_service.dart';
import '../../services/product_seeding_service.dart';
import '../../services/stripe_service.dart';
import '../service_locator.dart';

void initMiscModules() {
  // Profile
  sl.registerFactory(() => ProfileCubit(repository: sl()));

  // Stripe
  sl.registerLazySingleton(() => StripeService());

  // Chat
  sl.registerLazySingleton<ChatRemoteDataSource>(
    () => ChatFirestoreDataSource(sl(), sl()),
  );
  sl.registerLazySingleton<ChatRepository>(
    () => ChatRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerFactory(() => ChatCubit(chatRepository: sl()));

  // Notifications
  sl.registerLazySingleton(() => NotificationsCubit(sl()));
  sl.registerLazySingleton(
    () => NotificationService(
      sl(instanceName: 'notifications_box'),
      firestore: sl(),
      auth: sl(),
    ),
  );

  // Coupons
  sl.registerLazySingleton<CouponRemoteDataSource>(
    () => CouponFirestoreDataSource(),
  );
  sl.registerLazySingleton<CouponRepository>(() => CouponRepositoryImpl(sl()));
  sl.registerLazySingleton(() => GetCoupons(sl()));
  sl.registerLazySingleton(() => MarkCouponAsUsed(sl()));
  sl.registerFactory(
    () => CouponCubit(getCoupons: sl(), markCouponAsUsed: sl()),
  );

  // Seeding
  sl.registerLazySingleton(() => ProductSeedingService());
}
