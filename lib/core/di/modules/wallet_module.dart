import '../../../../features/wallet/data/datasources/wallet_firestore_data_source.dart';
import '../../../../features/wallet/data/datasources/wallet_local_data_source.dart';
import '../../../../features/wallet/data/datasources/wallet_remote_data_source.dart';
import '../../../../features/wallet/data/repositories/wallet_repository_impl.dart';
import '../../../../features/wallet/domain/repositories/wallet_repository.dart';
import '../../../../features/wallet/domain/usecases/get_wallet_balance.dart';
import '../../../../features/wallet/domain/usecases/get_wallet_transactions.dart';
import '../../../../features/wallet/domain/usecases/pay_wallet.dart';
import '../../../../features/wallet/domain/usecases/top_up_wallet.dart';
import '../../../../features/wallet/presentation/cubit/wallet_cubit.dart';
import '../service_locator.dart';

void initWalletModule() {
  sl.registerLazySingleton<WalletLocalDataSource>(
    () => WalletLocalDataSourceImpl(box: sl(instanceName: 'wallet_box')),
  );
  sl.registerLazySingleton<WalletRemoteDataSource>(
    () => WalletFirestoreDataSource(sl(), sl()),
  );
  sl.registerLazySingleton<WalletRepository>(
    () => WalletRepositoryImpl(localDataSource: sl(), remoteDataSource: sl()),
  );

  sl.registerLazySingleton(() => GetWalletBalance(sl()));
  sl.registerLazySingleton(() => GetWalletTransactions(sl()));
  sl.registerLazySingleton(() => TopUpWallet(sl()));
  sl.registerLazySingleton(() => PayWallet(sl()));

  sl.registerFactory(
    () => WalletCubit(
      getWalletBalance: sl(),
      getWalletTransactions: sl(),
      topUpWallet: sl(),
      payWallet: sl(),
      stripeService: sl(),
    ),
  );
}
