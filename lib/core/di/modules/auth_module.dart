import '../../../../features/auth/data/datasources/auth_local_data_source.dart';
import '../../../../features/auth/data/datasources/auth_remote_data_source.dart';
import '../../../../features/auth/data/datasources/auth_firebase_data_source.dart';
import '../../../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../../../features/auth/domain/repositories/auth_repository.dart';
import '../../../../features/auth/domain/usecases/login_usecase.dart';
import '../../../../features/auth/domain/usecases/register_usecase.dart';
import '../../../../features/auth/domain/usecases/sign_in_with_google_use_case.dart';
import '../../../../features/auth/domain/usecases/sign_in_with_apple_use_case.dart';
import '../../../../features/auth/domain/usecases/send_password_reset_email_use_case.dart';
import '../../../../features/auth/presentation/login/cubit/login_cubit.dart';
import '../../../../features/auth/presentation/register/cubit/register_cubit.dart';
import '../../bloc/app_bloc.dart';
import '../service_locator.dart';

void initAuthModule() {
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthFirebaseDataSource(
      firebaseAuth: sl(),
      googleSignIn: sl(),
      firestore: sl(),
    ),
  );

  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(storage: sl()),
  );

  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
      networkInfo: sl(),
      notificationService: sl(),
    ),
  );

  // Use Cases
  sl.registerLazySingleton(() => LoginUseCase(sl()));
  sl.registerLazySingleton(() => RegisterUseCase(sl()));
  sl.registerLazySingleton(() => SignInWithGoogleUseCase(sl()));
  sl.registerLazySingleton(() => SignInWithAppleUseCase(sl()));
  sl.registerLazySingleton(() => SendPasswordResetEmailUseCase(sl()));

  sl.registerLazySingleton(
    () => AppBloc(
      authRepository: sl(),
      storageService: sl(),
      wishlistRepository: sl(),
      cartRepository: sl(),
      notificationService: sl(),
    ),
  );

  sl.registerFactory(
    () => LoginCubit(
      loginUseCase: sl(),
      signInWithGoogleUseCase: sl(),
      signInWithAppleUseCase: sl(),
      sendPasswordResetEmailUseCase: sl(),
      appBloc: sl(),
    ),
  );
  sl.registerFactory(
    () => RegisterCubit(
      registerUseCase: sl(),
      signInWithGoogleUseCase: sl(),
      signInWithAppleUseCase: sl(),
      appBloc: sl(),
    ),
  );
}
