import '../../../../features/wishlist/data/datasources/wishlist_local_data_source.dart';
import '../../../../features/wishlist/data/datasources/wishlist_remote_data_source.dart';
import '../../../../features/wishlist/data/datasources/wishlist_firestore_data_source.dart';
import '../../../../features/wishlist/data/repositories/wishlist_repository_impl.dart';
import '../../../../features/wishlist/domain/repositories/wishlist_repository.dart';
import '../../../../features/wishlist/domain/usecases/get_wishlist_usecase.dart';
import '../../../../features/wishlist/domain/usecases/is_wishlisted_usecase.dart';
import '../../../../features/wishlist/domain/usecases/toggle_wishlist_usecase.dart';
import '../../../../features/wishlist/domain/usecases/sync_wishlist_usecase.dart';
import '../../../../features/wishlist/presentation/cubit/wishlist_cubit.dart';
import '../service_locator.dart';

void initWishlistModule() {
  sl.registerLazySingleton<WishlistLocalDataSource>(
    () => WishlistLocalDataSourceImpl(sl(instanceName: 'wishlist_box')),
  );

  sl.registerLazySingleton<WishlistRemoteDataSource>(
    () => WishlistFirestoreDataSource(firestore: sl(), auth: sl()),
  );

  sl.registerLazySingleton<WishlistRepository>(
    () => WishlistRepositoryImpl(
      localDataSource: sl(),
      remoteDataSource: sl(),
      productRepository: sl(),
    ),
  );

  sl.registerLazySingleton(() => GetWishlistUseCase(sl()));
  sl.registerLazySingleton(() => ToggleWishlistUseCase(sl()));
  sl.registerLazySingleton(() => IsWishlistedUseCase(sl()));
  sl.registerLazySingleton(() => SyncWishlistUseCase(sl()));

  sl.registerFactory(
    () => WishlistCubit(
      getWishlistUseCase: sl(),
      toggleWishlistUseCase: sl(),
      syncWishlistUseCase: sl(),
    ),
  );
}
