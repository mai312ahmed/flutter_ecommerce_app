import '../../../../core/error/exceptions.dart';
import '../../../../core/services/storage_service.dart';
import '../models/user_model.dart';

abstract class AuthLocalDataSource {
  Future<void> saveToken(String token);

  Future<String?> getToken();

  Future<void> deleteToken();

  Future<void> saveRefreshToken(String refreshToken);

  Future<String?> getRefreshToken();

  Future<void> deleteRefreshToken();

  Future<void> saveUser(UserModel user);

  Future<UserModel?> getCachedUser();

  Future<void> deleteUser();

  Future<bool> isLoggedIn();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final StorageService storage;

  AuthLocalDataSourceImpl({required this.storage});

  @override
  Future<void> saveToken(String token) async {
    try {
      await storage.saveData(StorageKeys.authToken, token);
      await storage.saveData(StorageKeys.isLoggedIn, true);
    } catch (e) {
      throw CacheException(message: 'errors.cache_error');
    }
  }

  @override
  Future<String?> getToken() async {
    try {
      return await storage.getData<String>(StorageKeys.authToken);
    } catch (e) {
      throw CacheException(message: 'errors.cache_error');
    }
  }

  @override
  Future<void> deleteToken() async {
    try {
      await storage.deleteData(StorageKeys.authToken);
      await storage.deleteData(StorageKeys.isLoggedIn);
    } catch (e) {
      throw CacheException(message: 'errors.cache_error');
    }
  }

  @override
  Future<void> deleteRefreshToken() async {
    try {
      await storage.deleteData(StorageKeys.refreshToken);
    } catch (e) {
      throw CacheException(message: 'errors.cache_error');
    }
  }

  @override
  Future<void> saveRefreshToken(String refreshToken) async {
    try {
      await storage.saveData(StorageKeys.refreshToken, refreshToken);
    } catch (e) {
      throw CacheException(message: 'errors.cache_error');
    }
  }

  @override
  Future<String?> getRefreshToken() async {
    try {
      return await storage.getData<String>(StorageKeys.refreshToken);
    } catch (e) {
      throw CacheException(message: 'errors.cache_error');
    }
  }

  @override
  Future<void> saveUser(UserModel user) async {
    try {
      await storage.saveData(StorageKeys.userData, user);
    } catch (e) {
      throw CacheException(message: 'errors.cache_error');
    }
  }

  @override
  Future<UserModel?> getCachedUser() async {
    try {
      return await storage.getData<UserModel>(StorageKeys.userData);
    } catch (e) {
      throw CacheException(message: 'errors.cache_error');
    }
  }

  @override
  Future<void> deleteUser() async {
    try {
      await storage.deleteData(StorageKeys.userData);
    } catch (e) {
      throw CacheException(message: 'errors.cache_error');
    }
  }

  @override
  Future<bool> isLoggedIn() async {
    try {
      final isLoggedIn = await storage.getData<bool>(StorageKeys.isLoggedIn);
      return isLoggedIn ?? false;
    } catch (e) {
      return false;
    }
  }
}
