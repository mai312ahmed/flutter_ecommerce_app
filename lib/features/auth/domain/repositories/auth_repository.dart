import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce_app/core/error/failures.dart';
import 'package:flutter_ecommerce_app/features/auth/data/models/auth_response_model.dart';
import 'package:flutter_ecommerce_app/features/auth/data/models/user_model.dart';

abstract class AuthRepository {
  Future<Either<Failure, AuthResponseModel>> login({
    required String email,
    required String password,
  });

  Future<Either<Failure, AuthResponseModel>> register({
    required String name,
    required String email,
    required String password,
  });

  Future<Either<Failure, AuthResponseModel>> signInWithGoogle();

  Future<Either<Failure, AuthResponseModel>> signInWithApple();

  Future<Either<Failure, UserModel>> getCurrentUser();

  Future<Either<Failure, UserModel>> updateProfile({
    String? name,
    String? phoneNumber,
    String? email,
    String? avatar,
  });

  Future<Either<Failure, void>> changePassword({
    required String oldPassword,
    required String newPassword,
  });

  Future<Either<Failure, void>> sendPasswordResetEmail(String email);

  Future<Either<Failure, void>> logout();

  Future<bool> isLoggedIn();

  Future<String?> getStoredToken();

  Future<bool> validateToken();
}
