import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce_app/core/error/failures.dart';
import 'package:flutter_ecommerce_app/features/auth/data/models/auth_response_model.dart';
import 'package:flutter_ecommerce_app/features/auth/domain/repositories/auth_repository.dart';
import '../../../../core/utils/validation_logic.dart';

import 'package:injectable/injectable.dart';

@injectable
class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  Future<Either<Failure, AuthResponseModel>> execute({
    required String email,
    required String password,
  }) async {
    final emailError = ValidationLogic.validateEmail(email);
    if (emailError != null) return Left(ValidationFailure(emailError));

    final passwordError = ValidationLogic.validatePassword(password);
    if (passwordError != null) return Left(ValidationFailure(passwordError));

    return await repository.login(email: email, password: password);
  }
}
