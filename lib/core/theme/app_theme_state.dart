import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

/// Enum para los temas de la aplicación
enum AppThemeMode {
  light,
  dark,
  system;

  String get label {
    switch (this) {
      case AppThemeMode.light:
        return 'Claro';
      case AppThemeMode.dark:
        return 'Oscuro';
      case AppThemeMode.system:
        return 'Sistema';
    }
  }

  IconData get icon {
    switch (this) {
      case AppThemeMode.light:
        return Icons.light_mode;
      case AppThemeMode.dark:
        return Icons.dark_mode;
      case AppThemeMode.system:
        return Icons.brightness_auto;
    }
  }

  ThemeMode get toThemeMode {
    switch (this) {
      case AppThemeMode.light:
        return ThemeMode.light;
      case AppThemeMode.dark:
        return ThemeMode.dark;
      case AppThemeMode.system:
        return ThemeMode.system;
    }
  }
}

/// Estado del tema de la aplicación
class AppThemeState extends Equatable {
  const AppThemeState({
    this.themeMode = AppThemeMode.dark,
    this.isScientificMode = false,
  });

  final AppThemeMode themeMode;
  final bool isScientificMode;

  AppThemeState copyWith({
    AppThemeMode? themeMode,
    bool? isScientificMode,
  }) {
    return AppThemeState(
      themeMode: themeMode ?? this.themeMode,
      isScientificMode: isScientificMode ?? this.isScientificMode,
    );
  }

  @override
  List<Object?> get props => [themeMode, isScientificMode];

  /// Convierte a JSON para persistencia
  Map<String, dynamic> toJson() {
    return {
      'themeMode': themeMode.index,
      'isScientificMode': isScientificMode,
    };
  }

  /// Crea desde JSON
  factory AppThemeState.fromJson(Map<String, dynamic> json) {
    return AppThemeState(
      themeMode: AppThemeMode.values[json['themeMode'] as int],
      isScientificMode: json['isScientificMode'] as bool,
    );
  }
}
