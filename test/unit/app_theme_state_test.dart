import 'package:flutter_test/flutter_test.dart';
import 'package:calculadora/core/theme/app_theme_state.dart';
import 'package:flutter/material.dart';

void main() {
  group('AppThemeMode', () {
    test('light should have correct label', () {
      expect(AppThemeMode.light.label, 'Claro');
    });

    test('dark should have correct label', () {
      expect(AppThemeMode.dark.label, 'Oscuro');
    });

    test('system should have correct label', () {
      expect(AppThemeMode.system.label, 'Sistema');
    });

    test('light should have light_mode icon', () {
      expect(AppThemeMode.light.icon, Icons.light_mode);
    });

    test('dark should have dark_mode icon', () {
      expect(AppThemeMode.dark.icon, Icons.dark_mode);
    });

    test('toThemeMode should return correct ThemeMode', () {
      expect(AppThemeMode.light.toThemeMode, ThemeMode.light);
      expect(AppThemeMode.dark.toThemeMode, ThemeMode.dark);
      expect(AppThemeMode.system.toThemeMode, ThemeMode.system);
    });
  });

  group('AppThemeState', () {
    test('initial state should have dark theme', () {
      const state = AppThemeState();
      
      expect(state.themeMode, AppThemeMode.dark);
      expect(state.isScientificMode, false);
    });

    test('copyWith should update specific fields', () {
      const state = AppThemeState();
      final newState = state.copyWith(
        themeMode: AppThemeMode.light,
        isScientificMode: true,
      );
      
      expect(newState.themeMode, AppThemeMode.light);
      expect(newState.isScientificMode, true);
    });

    test('should serialize to JSON correctly', () {
      const state = AppThemeState(
        themeMode: AppThemeMode.light,
        isScientificMode: true,
      );
      
      final json = state.toJson();
      
      expect(json['themeMode'], AppThemeMode.light.index);
      expect(json['isScientificMode'], true);
    });

    test('should deserialize from JSON correctly', () {
      final json = {
        'themeMode': AppThemeMode.light.index,
        'isScientificMode': true,
      };
      
      final state = AppThemeState.fromJson(json);
      
      expect(state.themeMode, AppThemeMode.light);
      expect(state.isScientificMode, true);
    });

    test('props should include all fields', () {
      const state1 = AppThemeState(
        themeMode: AppThemeMode.dark,
        isScientificMode: false,
      );
      const state2 = AppThemeState(
        themeMode: AppThemeMode.dark,
        isScientificMode: false,
      );
      
      expect(state1, equals(state2));
    });
  });
}
