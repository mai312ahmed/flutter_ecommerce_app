import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce_app/core/error/failures.dart';
import 'package:flutter_ecommerce_app/features/auth/data/models/user_model.dart';
import 'package:flutter_ecommerce_app/features/auth/domain/entities/user.dart';
import 'package:flutter_ecommerce_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_ecommerce_app/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late ProfileCubit cubit;
  late MockAuthRepository mockAuthRepository;

  final tUserModel = UserModel(
    id: '1',
    name: 'Test User',
    email: 'test@example.com',
    provider: AuthProvider.email,
    createdAt: DateTime.now(),
  );

  setUp(() {
    mockAuthRepository = MockAuthRepository();
    cubit = ProfileCubit(repository: mockAuthRepository);
  });

  tearDown(() {
    cubit.close();
  });

  group('ProfileCubit', () {
    test('initial state should be ProfileState()', () {
      expect(cubit.state, const ProfileState());
    });

    blocTest<ProfileCubit, ProfileState>(
      'updateProfile emits loading and success on successful update',
      build: () {
        when(
          () => mockAuthRepository.updateProfile(
            name: any(named: 'name'),
            phoneNumber: any(named: 'phoneNumber'),
            email: any(named: 'email'),
            avatar: any(named: 'avatar'),
          ),
        ).thenAnswer((_) async => Right(tUserModel));
        return cubit;
      },
      act: (cubit) => cubit.updateProfile(name: 'New Name'),
      expect: () => [
        const ProfileState(status: ProfileStatus.loading),
        ProfileState(status: ProfileStatus.success, user: tUserModel),
      ],
    );

    blocTest<ProfileCubit, ProfileState>(
      'changePassword emits passwordChanged on success',
      build: () {
        when(
          () => mockAuthRepository.changePassword(
            oldPassword: any(named: 'oldPassword'),
            newPassword: any(named: 'newPassword'),
          ),
        ).thenAnswer((_) async => const Right(null));
        return cubit;
      },
      act: (cubit) =>
          cubit.changePassword(currentPassword: 'old', newPassword: 'new'),
      expect: () => [
        const ProfileState(status: ProfileStatus.loading),
        const ProfileState(status: ProfileStatus.passwordChanged),
      ],
    );

    blocTest<ProfileCubit, ProfileState>(
      'updateProfile emits failure on error',
      build: () {
        when(
          () => mockAuthRepository.updateProfile(
            name: any(named: 'name'),
            phoneNumber: any(named: 'phoneNumber'),
            email: any(named: 'email'),
            avatar: any(named: 'avatar'),
          ),
        ).thenAnswer((_) async => const Left(ServerFailure('error')));
        return cubit;
      },
      act: (cubit) => cubit.updateProfile(name: 'New Name'),
      expect: () => [
        const ProfileState(status: ProfileStatus.loading),
        const ProfileState(
          status: ProfileStatus.failure,
          errorMessage: 'error',
        ),
      ],
    );
  });
}
