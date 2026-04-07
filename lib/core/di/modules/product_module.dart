import '../../../../features/products/data/datasources/product_firestore_data_source.dart';
import '../../../../features/products/data/datasources/product_local_data_source.dart';
import '../../../../features/products/data/datasources/product_remote_data_source.dart';
import '../../../../features/products/data/repositories/product_repository_impl.dart';
import '../../../../features/products/domain/repositories/product_repository.dart';
import '../../../../features/products/domain/usecases/get_categories_usecase.dart';
import '../../../../features/products/domain/usecases/get_product_details_usecase.dart';
import '../../../../features/products/domain/usecases/get_products_usecase.dart';
import '../../../../features/products/domain/usecases/search_products_usecase.dart';
import '../../../../features/products/domain/usecases/clear_product_cache_usecase.dart';
import '../../../../features/products/presentation/cubit/product_cubit.dart';
import '../../../../features/products/presentation/cubit/search_cubit.dart';
import '../service_locator.dart';

void initProductModule() {
  sl.registerLazySingleton<ProductRemoteDataSource>(
    () => ProductFirestoreDataSource(),
  );

  sl.registerLazySingleton<ProductLocalDataSource>(
    () => ProductLocalDataSourceImpl(sl(instanceName: 'product_cache_box')),
  );

  sl.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  sl.registerLazySingleton(() => GetProductsUseCase(sl()));
  sl.registerLazySingleton(() => GetProductDetailsUseCase(sl()));
  sl.registerLazySingleton(() => GetCategoriesUseCase(sl()));
  sl.registerLazySingleton(() => SearchProductsUseCase(sl()));
  sl.registerLazySingleton(() => ClearProductCacheUseCase(sl()));

  sl.registerFactory(
    () => ProductCubit(sl(), sl(), sl(), sl()),
  );
  sl.registerFactory(() => SearchCubit(sl()));
}
