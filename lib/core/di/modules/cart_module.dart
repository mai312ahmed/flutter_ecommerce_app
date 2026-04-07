import '../../../../features/cart/data/datasources/cart_local_data_source.dart';
import '../../../../features/cart/data/datasources/cart_remote_data_source.dart';
import '../../../../features/cart/data/datasources/cart_firestore_data_source.dart';
import '../../../../features/cart/data/repositories/cart_repository_impl.dart';
import '../../../../features/cart/domain/repositories/cart_repository.dart';
import '../../../../features/cart/domain/usecases/add_to_cart_usecase.dart';
import '../../../../features/cart/domain/usecases/clear_cart_usecase.dart';
import '../../../../features/cart/domain/usecases/clear_selected_cart_items_usecase.dart';
import '../../../../features/cart/domain/usecases/get_cart_items_usecase.dart';
import '../../../../features/cart/domain/usecases/remove_from_cart_usecase.dart';
import '../../../../features/cart/domain/usecases/update_cart_item_details_usecase.dart';
import '../../../../features/cart/domain/usecases/update_cart_item_selection_usecase.dart';
import '../../../../features/cart/domain/usecases/update_cart_item_usecase.dart';
import '../../../../features/cart/presentation/cubit/cart_cubit.dart';
import '../service_locator.dart';

void initCartModule() {
  sl.registerLazySingleton<CartLocalDataSource>(
    () => CartLocalDataSourceImpl(sl(instanceName: 'cart_box')),
  );

  sl.registerLazySingleton<CartRemoteDataSource>(
    () => CartFirestoreDataSource(firestore: sl(), auth: sl()),
  );

  sl.registerLazySingleton<CartRepository>(
    () => CartRepositoryImpl(
      localDataSource: sl(),
      remoteDataSource: sl(),
      productRepository: sl(),
    ),
  );

  sl.registerLazySingleton(() => GetCartItemsUseCase(sl()));
  sl.registerLazySingleton(() => AddToCartUseCase(sl()));
  sl.registerLazySingleton(() => RemoveFromCartUseCase(sl()));
  sl.registerLazySingleton(() => UpdateCartItemUseCase(sl()));
  sl.registerLazySingleton(() => ClearCartUseCase(sl()));
  sl.registerLazySingleton(() => UpdateCartItemDetailsUseCase(sl()));
  sl.registerLazySingleton(() => UpdateCartItemSelectionUseCase(sl()));
  sl.registerLazySingleton(() => ClearSelectedCartItemsUseCase(sl()));

  sl.registerFactory(
    () => CartCubit(sl(), sl(), sl(), sl(), sl(), sl(), sl(), sl()),
  );
}
