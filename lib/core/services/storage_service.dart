import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';
import '../error/exceptions.dart';

abstract class StorageService {
  Future<void> init();
  Future<void> saveData<T>(String key, T value);
  Future<T?> getData<T>(String key);
  Future<void> deleteData(String key);
  Future<void> clearAll();
  Future<bool> hasData(String key);
}

class HiveStorageService implements StorageService {
  static const String _boxName = 'app_storage';
  Box? _box;

  @override
  Future<void> init() async {
    try {
      if (kIsWeb) {
        await Hive.initFlutter();
      } else if (Platform.isWindows) {
        final dir = await getApplicationSupportDirectory();
        Hive.init(dir.path);
      } else {
        await Hive.initFlutter();
      }
      try {
        _box = await Hive.openBox(_boxName);
      } catch (e) {
        debugPrint('Error opening $_boxName: $e. Recreating...');
        await Hive.deleteBoxFromDisk(_boxName);
        _box = await Hive.openBox(_boxName);
      }
    } catch (e) {
      throw CacheException(message: 'Failed to initialize storage: $e');
    }
  }

  Box get _getBox {
    if (_box == null || !_box!.isOpen) {
      throw CacheException(message: 'Storage not initialized');
    }
    return _box!;
  }

  @override
  Future<void> saveData<T>(String key, T value) async {
    try {
      await _getBox.put(key, value);
    } catch (e) {
      throw CacheException(message: 'Failed to save data: $e');
    }
  }

  @override
  Future<T?> getData<T>(String key) async {
    try {
      return _getBox.get(key) as T?;
    } catch (e) {
      throw CacheException(message: 'Failed to get data: $e');
    }
  }

  @override
  Future<void> deleteData(String key) async {
    try {
      await _getBox.delete(key);
    } catch (e) {
      throw CacheException(message: 'Failed to delete data: $e');
    }
  }

  @override
  Future<void> clearAll() async {
    try {
      await _getBox.clear();
    } catch (e) {
      throw CacheException(message: 'Failed to clear storage: $e');
    }
  }

  @override
  Future<bool> hasData(String key) async {
    try {
      return _getBox.containsKey(key);
    } catch (e) {
      throw CacheException(message: 'Failed to check data: $e');
    }
  }
}

class StorageKeys {
  static const String authToken = 'auth_token';
  static const String refreshToken = 'refresh_token';
  static const String userData = 'user_data';
  static const String isLoggedIn = 'is_logged_in';
  static const String cartItems = 'cart_items';
  static const String language = 'language';
  static const String theme = 'theme';
  static const String isFirstTime = 'is_first_time';
}
