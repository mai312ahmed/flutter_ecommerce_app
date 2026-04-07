import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce_app/core/error/exceptions.dart';
import 'package:flutter_ecommerce_app/core/error/failures.dart';
import 'package:flutter_ecommerce_app/core/connectivity/network_info.dart';
import 'package:flutter_ecommerce_app/core/services/notification_service.dart';
import 'package:flutter_ecommerce_app/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:flutter_ecommerce_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:flutter_ecommerce_app/features/auth/data/models/auth_response_model.dart';
import 'package:flutter_ecommerce_app/features/auth/data/models/user_model.dart';
import 'package:flutter_ecommerce_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_ecommerce_app/core/di/injection.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;
  final NetworkInfo networkInfo;
  final NotificationService notificationService;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
    required this.notificationService,
  });

  Failure _mapExceptionToFailure(Exception e) {
    if (e is AppException) {
      return ServerFailure(e.message);
    }
    return ServerFailure(e.toString());
  }

  @override
  Future<Either<Failure, AuthResponseModel>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await remoteDataSource.login(
        email: email,
        password: password,
      );
      return await _handleAuthSuccess(response);
    } on Exception catch (e) {
      return Left(_mapExceptionToFailure(e));
    }
  }

  @override
  Future<Either<Failure, AuthResponseModel>> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final response = await remoteDataSource.register(
        name: name,
        email: email,
        password: password,
      );
      return await _handleAuthSuccess(response);
    } on Exception catch (e) {
      return Left(_mapExceptionToFailure(e));
    }
  }

  @override
  Future<Either<Failure, AuthResponseModel>> signInWithGoogle() async {
    try {
      final response = await remoteDataSource.signInWithGoogle();
      return await _handleAuthSuccess(response);
    } on Exception catch (e) {
      return Left(_mapExceptionToFailure(e));
    }
  }

  @override
  Future<Either<Failure, AuthResponseModel>> signInWithApple() async {
    try {
      final response = await remoteDataSource.signInWithApple();
      return await _handleAuthSuccess(response);
    } on Exception catch (e) {
      return Left(_mapExceptionToFailure(e));
    }
  }

  Future<Either<Failure, AuthResponseModel>> _handleAuthSuccess(
    AuthResponseModel response,
  ) async {
    await localDataSource.saveUser(response.user);
    final fcmToken = await notificationService.getToken();
    await remoteDataSource.updateFcmToken(fcmToken);
    return Right(response);
  }

  @override
  Future<Either<Failure, UserModel>> getCurrentUser() async {
    if (await networkInfo.isConnected) {
      try {
        final user = await remoteDataSource.getCurrentUser();
        await localDataSource.saveUser(user);
        return Right(user);
      } on Exception catch (_) {
        return _getCachedUser();
      }
    } else {
      return _getCachedUser();
    }
  }

  Future<Either<Failure, UserModel>> _getCachedUser() async {
    try {
      final cachedUser = await localDataSource.getCachedUser();
      if (cachedUser != null) {
        return Right(cachedUser);
      }
      return Left(CacheFailure());
    } catch (_) {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, UserModel>> updateProfile({
    String? name,
    String? phoneNumber,
    String? email,
    String? avatar,
  }) async {
    try {
      final user = await remoteDataSource.updateProfile(
        name: name,
        phoneNumber: phoneNumber,
        email: email,
        avatar: avatar,
      );
      await localDataSource.saveUser(user);
      return Right(user);
    } on Exception catch (e) {
      return Left(_mapExceptionToFailure(e));
    }
  }

  @override
  Future<Either<Failure, void>> changePassword({
    required String oldPassword,
    required String newPassword,
  }) async {
    try {
      await remoteDataSource.changePassword(
        oldPassword: oldPassword,
        newPassword: newPassword,
      );
      return const Right(null);
    } on Exception catch (e) {
      return Left(_mapExceptionToFailure(e));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await localDataSource.deleteUser();
      await localDataSource.deleteToken();
      await remoteDataSource.clearFcmToken();

      await clearAllLocalData();

      await remoteDataSource.logout();
      return const Right(null);
    } on Exception catch (e) {
      return Left(_mapExceptionToFailure(e));
    }
  }

  @override
  Future<bool> isLoggedIn() async {
    try {
      return await remoteDataSource.isLoggedIn();
    } catch (e) {
      return false;
    }
  }

  @override
  Future<String?> getStoredToken() async {
    try {
      return await remoteDataSource.getStoredToken();
    } catch (e) {
      return null;
    }
  }

  @override
  Future<bool> validateToken() async {
    try {
      return await remoteDataSource.validateToken();
    } catch (e) {
      return false;
    }
  }

  @override
  Future<Either<Failure, void>> sendPasswordResetEmail(String email) async {
    try {
      await remoteDataSource.sendPasswordResetEmail(email);
      return const Right(null);
    } on Exception catch (e) {
      return Left(_mapExceptionToFailure(e));
    }
  }
}
