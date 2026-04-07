import '../../../../features/orders/data/datasources/order_firestore_data_source.dart';
import '../../../../features/orders/data/datasources/order_remote_data_source.dart';
import '../../../../features/orders/data/repositories/order_repository_impl.dart';
import '../../../../features/orders/domain/repositories/order_repository.dart';
import '../../../../features/orders/domain/usecases/cancel_order_usecase.dart';
import '../../../../features/orders/domain/usecases/get_orders_usecase.dart';
import '../../../../features/orders/domain/usecases/place_order_usecase.dart';
import '../../../../features/orders/domain/usecases/return_order_usecase.dart';
import '../../../../features/orders/domain/usecases/cancel_return_order_usecase.dart';
import '../../../../features/orders/presentation/cubit/checkout/checkout_cubit.dart';
import '../../../../features/orders/presentation/cubit/order_cubit.dart';
import '../service_locator.dart';

void initOrderModule() {
  sl.registerLazySingleton<OrderRemoteDataSource>(
    () => OrderFirestoreDataSource(),
  );

  sl.registerLazySingleton<OrderRepository>(
    () => OrderRepositoryImpl(remoteDataSource: sl()),
  );

  sl.registerLazySingleton(() => PlaceOrderUseCase(sl()));
  sl.registerLazySingleton(() => GetOrdersUseCase(sl()));
  sl.registerLazySingleton(() => CancelOrderUseCase(sl()));
  sl.registerLazySingleton(() => ReturnOrderUseCase(sl()));
  sl.registerLazySingleton(() => CancelReturnOrderUseCase(sl()));

  sl.registerFactory(() => OrderCubit(sl(), sl(), sl(), sl(), sl()));
  sl.registerFactory(() => CheckoutCubit(stripeService: sl()));
}
