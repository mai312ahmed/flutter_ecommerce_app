import '../models/auth_response_model.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<AuthResponseModel> login({
    required String email,
    required String password,
  });
  Future<AuthResponseModel> register({
    required String name,
    required String email,
    required String password,
  });
  Future<AuthResponseModel> signInWithGoogle();
  Future<AuthResponseModel> signInWithApple();
  Future<void> logout();
  Future<UserModel> getCurrentUser();
  Future<bool> isLoggedIn();
  Future<String?> getStoredToken();
  Future<bool> validateToken();
  Future<UserModel> updateProfile({
    String? name,
    String? phoneNumber,
    String? email,
    String? avatar,
  });
  Future<void> changePassword({
    required String oldPassword,
    required String newPassword,
  });
  Future<void> sendPasswordResetEmail(String email);
  Future<void> updateFcmToken(String? token);
  Future<void> clearFcmToken();
}
