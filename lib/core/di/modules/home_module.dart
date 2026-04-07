import '../service_locator.dart';
import '../../../../features/home/domain/repositories/banner_repository.dart';
import '../../../../features/home/data/repositories/banner_repository_impl.dart';
import '../../../../features/home/data/datasources/banner_remote_data_source.dart';
import '../../../../features/home/data/datasources/banner_firestore_data_source.dart';
import '../../../../features/home/presentation/cubit/home_cubit.dart';

void initHomeModule() {
  // Data Sources
  sl.registerLazySingleton<BannerRemoteDataSource>(
    () => BannerFirestoreDataSource(sl()),
  );

  // Repositories
  sl.registerLazySingleton<BannerRepository>(() => BannerRepositoryImpl(sl()));

  // Cubits
  sl.registerFactory(() => HomeCubit(bannerRepository: sl()));
}
