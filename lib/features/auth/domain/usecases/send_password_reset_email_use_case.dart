import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/utils/validation_logic.dart';
import '../repositories/auth_repository.dart';

@injectable
class SendPasswordResetEmailUseCase {
  final AuthRepository repository;

  SendPasswordResetEmailUseCase(this.repository);

  Future<Either<Failure, void>> execute(String email) async {
    final emailError = ValidationLogic.validateEmail(email);
    if (emailError != null) return Left(ValidationFailure(emailError));

    return await repository.sendPasswordResetEmail(email);
  }
}
