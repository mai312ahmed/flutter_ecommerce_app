import 'package:flutter/foundation.dart';
import 'package:equatable/equatable.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../../core/bloc/app_bloc.dart';
import '../../../../../core/bloc/app_event.dart';
import '../../../../../core/cubit/base_cubit.dart';
import '../../../domain/entities/user.dart';
import '../../../domain/usecases/login_usecase.dart';
import '../../../domain/usecases/sign_in_with_google_use_case.dart';
import '../../../domain/usecases/sign_in_with_apple_use_case.dart';
import '../../../domain/usecases/send_password_reset_email_use_case.dart';

part 'login_state.dart';

class LoginCubit extends BaseCubit<LoginState> {
  final LoginUseCase loginUseCase;
  final SignInWithGoogleUseCase signInWithGoogleUseCase;
  final SignInWithAppleUseCase signInWithAppleUseCase;
  final SendPasswordResetEmailUseCase sendPasswordResetEmailUseCase;
  final AppBloc appBloc;

  LoginCubit({
    required this.loginUseCase,
    required this.signInWithGoogleUseCase,
    required this.signInWithAppleUseCase,
    required this.sendPasswordResetEmailUseCase,
    required this.appBloc,
  }) : super(const LoginState());

  Future<void> login({required String email, required String password}) async {
    safeEmit(state.copyWith(status: LoginStatus.loading, isEmailLoading: true));
    final result = await loginUseCase.execute(email: email, password: password);
    _handleAuthResult(result, isEmail: true);
  }

  Future<void> loginWithGoogle() async {
    safeEmit(
      state.copyWith(status: LoginStatus.loading, isGoogleLoading: true),
    );
    final result = await signInWithGoogleUseCase.execute();
    _handleAuthResult(result, isGoogle: true);
  }

  Future<void> loginWithApple() async {
    safeEmit(state.copyWith(status: LoginStatus.loading, isAppleLoading: true));
    final result = await signInWithAppleUseCase.execute();
    _handleAuthResult(result, isApple: true);
  }

  void _handleAuthResult(
    dynamic result, {
    bool isEmail = false,
    bool isGoogle = false,
    bool isApple = false,
  }) {
    result.fold(
      (failure) => safeEmit(
        state.copyWith(
          status: LoginStatus.failure,
          errorMessage: failure.message,
          isEmailLoading: false,
          isGoogleLoading: false,
          isAppleLoading: false,
        ),
      ),
      (authResponse) {
        safeEmit(
          state.copyWith(
            status: LoginStatus.success,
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

  Future<void> forgotPassword({required String email}) async {
    safeEmit(state.copyWith(status: LoginStatus.loading));

    final result = await sendPasswordResetEmailUseCase.execute(email);

    result.fold(
      (failure) {
        debugPrint('Forgot Password Error: ${failure.message}');
        safeEmit(
          state.copyWith(
            status: LoginStatus.failure,
            errorMessage: failure.message,
          ),
        );
      },
      (_) => safeEmit(
        state.copyWith(
          status: LoginStatus.resetPasswordSent,
          successMessage: 'auth.reset_password_sent_msg'.tr(),
        ),
      ),
    );
  }
}
