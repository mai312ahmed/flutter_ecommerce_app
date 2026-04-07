import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../services/storage_service.dart';
import 'package:equatable/equatable.dart';

part 'theme_state.dart';

class ThemeCubit extends Cubit<ThemeState> {
  final StorageService storageService;

  ThemeCubit({required this.storageService}) : super(const ThemeState()) {
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final themeString = await storageService.getData<String>('theme_mode');
    ThemeMode themeMode;
    if (themeString == 'light') {
      themeMode = ThemeMode.light;
    } else if (themeString == 'dark') {
      themeMode = ThemeMode.dark;
    } else {
      themeMode = ThemeMode.system;
    }
    emit(ThemeState(themeMode: themeMode));
  }

  Future<void> setTheme(ThemeMode mode) async {
    String themeString;
    switch (mode) {
      case ThemeMode.light:
        themeString = 'light';
        break;
      case ThemeMode.dark:
        themeString = 'dark';
        break;
      case ThemeMode.system:
        themeString = 'system';
        break;
    }
    await storageService.saveData('theme_mode', themeString);
    emit(ThemeState(themeMode: mode));
  }

  Future<void> toggleTheme(bool isDark) async {
    await setTheme(isDark ? ThemeMode.dark : ThemeMode.light);
  }
}
