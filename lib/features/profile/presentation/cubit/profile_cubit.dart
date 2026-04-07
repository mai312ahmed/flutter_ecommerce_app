import 'package:injectable/injectable.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/cubit/base_cubit.dart';
import '../../../auth/domain/repositories/auth_repository.dart';
import '../../../auth/domain/entities/user.dart';

part 'profile_state.dart';

@injectable
class ProfileCubit extends BaseCubit<ProfileState> {
  final AuthRepository repository;

  ProfileCubit({required this.repository}) : super(const ProfileState());

  Future<void> updateProfile({
    String? name,
    String? phoneNumber,
    String? email,
    String? avatar,
  }) async {
    // Determine specific loading status
    final loadingStatus =
        avatar != null ? ProfileStatus.updatingImage : ProfileStatus.updatingInfo;

    safeEmit(state.copyWith(status: loadingStatus));

    final result = await repository.updateProfile(
      name: name,
      phoneNumber: phoneNumber,
      email: email,
      avatar: avatar,
    );

    result.fold(
      (failure) => safeEmit(
        state.copyWith(
          status: ProfileStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (user) =>
          safeEmit(state.copyWith(status: ProfileStatus.success, user: user)),
    );
  }

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    safeEmit(state.copyWith(status: ProfileStatus.loading));

    final result = await repository.changePassword(
      oldPassword: currentPassword,
      newPassword: newPassword,
    );

    result.fold(
      (failure) => safeEmit(
        state.copyWith(
          status: ProfileStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (_) => safeEmit(state.copyWith(status: ProfileStatus.passwordChanged)),
    );
  }

  void resetState() {
    safeEmit(const ProfileState());
  }
}
