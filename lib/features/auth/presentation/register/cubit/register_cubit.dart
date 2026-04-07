import 'package:equatable/equatable.dart';
import '../../../../../core/bloc/app_bloc.dart';
import '../../../../../core/bloc/app_event.dart';
import '../../../../../core/cubit/base_cubit.dart';
import '../../../domain/entities/user.dart';
import '../../../domain/usecases/register_usecase.dart';
import '../../../domain/usecases/sign_in_with_google_use_case.dart';
import '../../../domain/usecases/sign_in_with_apple_use_case.dart';

part 'register_state.dart';

class RegisterCubit extends BaseCubit<RegisterState> {
  final RegisterUseCase registerUseCase;
  final SignInWithGoogleUseCase signInWithGoogleUseCase;
  final SignInWithAppleUseCase signInWithAppleUseCase;
  final AppBloc appBloc;

  RegisterCubit({
    required this.registerUseCase,
    required this.signInWithGoogleUseCase,
    required this.signInWithAppleUseCase,
    required this.appBloc,
  }) : super(const RegisterState());

  Future<void> register({
    required String name,
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    safeEmit(
      state.copyWith(status: RegisterStatus.loading, isEmailLoading: true),
    );
    final result = await registerUseCase.execute(
      name: name,
      email: email,
      password: password,
      confirmPassword: confirmPassword,
    );
    _handleAuthResult(result);
  }

  Future<void> registerWithGoogle() async {
    safeEmit(
      state.copyWith(status: RegisterStatus.loading, isGoogleLoading: true),
    );
    final result = await signInWithGoogleUseCase.execute();
    _handleAuthResult(result);
  }

  Future<void> registerWithApple() async {
    safeEmit(
      state.copyWith(status: RegisterStatus.loading, isAppleLoading: true),
    );
    final result = await signInWithAppleUseCase.execute();
    _handleAuthResult(result);
  }

  void _handleAuthResult(dynamic result) {
    result.fold(
      (failure) => safeEmit(
        state.copyWith(
          status: RegisterStatus.failure,
          errorMessage: failure.message,
          isEmailLoading: false,
          isGoogleLoading: false,
          isAppleLoading: false,
        ),
      ),
      (authResponse) {
        safeEmit(
          state.copyWith(
            status: RegisterStatus.success,
            user: authResponse.user,
            isEmailLoading: false,
            isGoogleLoading: false,
            isAppleLoading: false,
          ),
        );
        appBloc.add(AppAuthenticated(authResponse.user));
      },
    );
  }
}
