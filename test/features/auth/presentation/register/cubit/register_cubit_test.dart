import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce_app/core/bloc/app_bloc.dart';
import 'package:flutter_ecommerce_app/core/bloc/app_event.dart';
import 'package:flutter_ecommerce_app/features/auth/data/models/auth_response_model.dart';
import 'package:flutter_ecommerce_app/features/auth/data/models/user_model.dart';
import 'package:flutter_ecommerce_app/features/auth/domain/entities/user.dart';
import 'package:flutter_ecommerce_app/features/auth/domain/usecases/register_usecase.dart';
import 'package:flutter_ecommerce_app/features/auth/domain/usecases/sign_in_with_google_use_case.dart';
import 'package:flutter_ecommerce_app/features/auth/domain/usecases/sign_in_with_apple_use_case.dart';
import 'package:flutter_ecommerce_app/features/auth/presentation/register/cubit/register_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockRegisterUseCase extends Mock implements RegisterUseCase {}

class MockSignInWithGoogleUseCase extends Mock
    implements SignInWithGoogleUseCase {}

class MockSignInWithAppleUseCase extends Mock
    implements SignInWithAppleUseCase {}

class MockAppBloc extends Mock implements AppBloc {}

void main() {
  late RegisterCubit cubit;
  late MockRegisterUseCase mockRegisterUseCase;
  late MockSignInWithGoogleUseCase mockSignInWithGoogleUseCase;
  late MockSignInWithAppleUseCase mockSignInWithAppleUseCase;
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
    mockRegisterUseCase = MockRegisterUseCase();
    mockSignInWithGoogleUseCase = MockSignInWithGoogleUseCase();
    mockSignInWithAppleUseCase = MockSignInWithAppleUseCase();
    mockAppBloc = MockAppBloc();

    cubit = RegisterCubit(
      registerUseCase: mockRegisterUseCase,
      signInWithGoogleUseCase: mockSignInWithGoogleUseCase,
      signInWithAppleUseCase: mockSignInWithAppleUseCase,
      appBloc: mockAppBloc,
    );

    registerFallbackValue(AppAuthenticated(tUserModel));
  });

  tearDown(() {
    cubit.close();
  });

  group('RegisterCubit', () {
    test('initial state should be RegisterState()', () {
      expect(cubit.state, const RegisterState());
    });

    blocTest<RegisterCubit, RegisterState>(
      'register emits loading and success on successful registration',
      build: () {
        when(
          () => mockRegisterUseCase.execute(
            name: any(named: 'name'),
            email: any(named: 'email'),
            password: any(named: 'password'),
            confirmPassword: any(named: 'confirmPassword'),
          ),
        ).thenAnswer((_) async => Right(tAuthResponse));
        return cubit;
      },
      act: (cubit) => cubit.register(
        name: 'Test User',
        email: 'test@example.com',
        password: 'password',
        confirmPassword: 'password',
      ),
      expect: () => [
        const RegisterState(
          status: RegisterStatus.loading,
          isEmailLoading: true,
        ),
        RegisterState(
          status: RegisterStatus.success,
          user: tUserModel,
          isEmailLoading: false,
        ),
      ],
      verify: (_) {
        verify(() => mockAppBloc.add(AppAuthenticated(tUserModel))).called(1);
      },
    );

    blocTest<RegisterCubit, RegisterState>(
      'registerWithGoogle emits loading and success on successful sign in',
      build: () {
        when(
          () => mockSignInWithGoogleUseCase.execute(),
        ).thenAnswer((_) async => Right(tAuthResponse));
        return cubit;
      },
      act: (cubit) => cubit.registerWithGoogle(),
      expect: () => [
        const RegisterState(
          status: RegisterStatus.loading,
          isGoogleLoading: true,
        ),
        RegisterState(
          status: RegisterStatus.success,
          user: tUserModel,
          isGoogleLoading: false,
        ),
      ],
    );
  });
}
