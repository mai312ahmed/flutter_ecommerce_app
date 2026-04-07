import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce_app/core/bloc/app_bloc.dart';
import 'package:flutter_ecommerce_app/core/bloc/app_event.dart';
import 'package:flutter_ecommerce_app/features/auth/data/models/auth_response_model.dart';
import 'package:flutter_ecommerce_app/features/auth/data/models/user_model.dart';
import 'package:flutter_ecommerce_app/features/auth/domain/entities/user.dart';
import 'package:flutter_ecommerce_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_ecommerce_app/features/auth/domain/usecases/login_usecase.dart';
import 'package:flutter_ecommerce_app/features/auth/domain/usecases/sign_in_with_google_use_case.dart';
import 'package:flutter_ecommerce_app/features/auth/domain/usecases/sign_in_with_apple_use_case.dart';
import 'package:flutter_ecommerce_app/features/auth/domain/usecases/send_password_reset_email_use_case.dart';
import 'package:flutter_ecommerce_app/features/auth/presentation/login/cubit/login_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

class MockLoginUseCase extends Mock implements LoginUseCase {}

class MockSignInWithGoogleUseCase extends Mock
    implements SignInWithGoogleUseCase {}

class MockSignInWithAppleUseCase extends Mock
    implements SignInWithAppleUseCase {}

class MockSendPasswordResetEmailUseCase extends Mock
    implements SendPasswordResetEmailUseCase {}

class MockAppBloc extends Mock implements AppBloc {}

void main() {
  late LoginCubit cubit;
  late MockLoginUseCase mockLoginUseCase;
  late MockSignInWithGoogleUseCase mockSignInWithGoogleUseCase;
  late MockSignInWithAppleUseCase mockSignInWithAppleUseCase;
  late MockSendPasswordResetEmailUseCase mockSendPasswordResetEmailUseCase;
  late MockAppBloc mockAppBloc;

  final tUserModel = UserModel(
    id: '1',
    name: 'Test User',
    email: 'test@example.com',
    provider: AuthProvider.email,
    createdAt: DateTime.now(),
  );

  final tAuthResponse = AuthResponseModel(
    user: tUserModel,
    token: 'token',
    expiresAt: DateTime.now().add(const Duration(hours: 1)),
  );

  setUp(() {
    mockLoginUseCase = MockLoginUseCase();
    mockSignInWithGoogleUseCase = MockSignInWithGoogleUseCase();
    mockSignInWithAppleUseCase = MockSignInWithAppleUseCase();
    mockSendPasswordResetEmailUseCase = MockSendPasswordResetEmailUseCase();
    mockAppBloc = MockAppBloc();

    cubit = LoginCubit(
      loginUseCase: mockLoginUseCase,
      signInWithGoogleUseCase: mockSignInWithGoogleUseCase,
      signInWithAppleUseCase: mockSignInWithAppleUseCase,
      sendPasswordResetEmailUseCase: mockSendPasswordResetEmailUseCase,
      appBloc: mockAppBloc,
    );

    registerFallbackValue(AppAuthenticated(tUserModel));
  });

  tearDown(() {
    cubit.close();
  });

  group('LoginCubit', () {
    test('initial state should be LoginState()', () {
      expect(cubit.state, const LoginState());
    });

    blocTest<LoginCubit, LoginState>(
      'login emits loading and success on successful email login',
      build: () {
        when(
          () => mockLoginUseCase.execute(
            email: any(named: 'email'),
            password: any(named: 'password'),
          ),
        ).thenAnswer((_) async => Right(tAuthResponse));
        return cubit;
      },
      act: (cubit) =>
          cubit.login(email: 'test@example.com', password: 'password'),
      expect: () => [
        const LoginState(status: LoginStatus.loading, isEmailLoading: true),
        LoginState(
          status: LoginStatus.success,
          user: tUserModel,
          isEmailLoading: false,
        ),
      ],
      verify: (_) {
        verify(() => mockAppBloc.add(AppAuthenticated(tUserModel))).called(1);
      },
    );

    blocTest<LoginCubit, LoginState>(
      'loginWithGoogle emits loading and success on successful sign in',
      build: () {
        when(
          () => mockSignInWithGoogleUseCase.execute(),
        ).thenAnswer((_) async => Right(tAuthResponse));
        return cubit;
      },
      act: (cubit) => cubit.loginWithGoogle(),
      expect: () => [
        const LoginState(status: LoginStatus.loading, isGoogleLoading: true),
        LoginState(
          status: LoginStatus.success,
          user: tUserModel,
          isGoogleLoading: false,
        ),
      ],
    );

    blocTest<LoginCubit, LoginState>(
      'forgotPassword emits resetPasswordSent on success',
      build: () {
        when(
          () => mockSendPasswordResetEmailUseCase.execute(any()),
        ).thenAnswer((_) async => const Right(null));
        return cubit;
      },
      act: (cubit) => cubit.forgotPassword(email: 'test@example.com'),
      expect: () => [
        const LoginState(status: LoginStatus.loading),
        const LoginState(
          status: LoginStatus.resetPasswordSent,
          successMessage: 'auth.reset_password_sent_msg',
        ),
      ],
    );
  });
}
