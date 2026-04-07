import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce_app/core/error/failures.dart';
import 'package:flutter_ecommerce_app/features/auth/data/models/auth_response_model.dart';
import 'package:flutter_ecommerce_app/features/auth/domain/repositories/auth_repository.dart';
import '../../../../core/utils/validation_logic.dart';

import 'package:injectable/injectable.dart';

@injectable
class RegisterUseCase {
  final AuthRepository repository;

  RegisterUseCase(this.repository);

  Future<Either<Failure, AuthResponseModel>> execute({
    required String name,
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    final nameError = ValidationLogic.validateName(name);
    if (nameError != null) return Left(ValidationFailure(nameError));

    final emailError = ValidationLogic.validateEmail(email);
    if (emailError != null) return Left(ValidationFailure(emailError));

    final passwordError = ValidationLogic.validatePassword(password);
    if (passwordError != null) return Left(ValidationFailure(passwordError));

    final confirmError = ValidationLogic.validatePasswordConfirmation(
      confirmPassword,
      password,
    );
    if (confirmError != null) return Left(ValidationFailure(confirmError));

    return await repository.register(
      name: name,
      email: email,
      password: password,
    );
  }
}
