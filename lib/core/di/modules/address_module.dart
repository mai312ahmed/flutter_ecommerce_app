import '../../../../features/address/data/datasources/address_remote_data_source.dart';
import '../../../../features/address/data/datasources/address_firestore_data_source.dart';
import '../../../../features/address/data/datasources/address_local_data_source.dart';
import '../../../../features/address/data/repositories/address_repository_impl.dart';
import '../../../../features/address/domain/repositories/address_repository.dart';
import '../../../../features/address/domain/usecases/add_address_usecase.dart';
import '../../../../features/address/domain/usecases/delete_address_usecase.dart';
import '../../../../features/address/domain/usecases/get_addresses_usecase.dart';
import '../../../../features/address/domain/usecases/update_address_usecase.dart';
import '../../../../features/address/presentation/cubit/address_cubit.dart';
import '../service_locator.dart';

void initAddressModule() {
  sl.registerLazySingleton<AddressLocalDataSource>(
    () => AddressLocalDataSourceImpl(sl(instanceName: 'address_box')),
  );
  sl.registerLazySingleton<AddressRemoteDataSource>(
    () => AddressFirestoreDataSource(sl(), sl()),
  );
  sl.registerLazySingleton<AddressRepository>(
    () => AddressRepositoryImpl(sl(), sl()),
  );

  sl.registerLazySingleton(() => GetAddressesUseCase(sl()));
  sl.registerLazySingleton(() => AddAddressUseCase(sl()));
  sl.registerLazySingleton(() => UpdateAddressUseCase(sl()));
  sl.registerLazySingleton(() => DeleteAddressUseCase(sl()));

  sl.registerFactory(
    () => AddressCubit(
      getAddressesUseCase: sl(),
      addAddressUseCase: sl(),
      deleteAddressUseCase: sl(),
      updateAddressUseCase: sl(),
    ),
  );
}
