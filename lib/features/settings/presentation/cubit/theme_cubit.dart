import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/theme/app_theme_state.dart';
import '../../../calculator/domain/repositories/settings_repository.dart';

part 'theme_cubit_state.dart';

/// Cubit para manejar el tema de la aplicación
class ThemeCubit extends Cubit<ThemeCubitState> {
  ThemeCubit({required SettingsRepository repository})
      : _repository = repository,
        super(const ThemeCubitState());

  final SettingsRepository _repository;

  /// Inicializa el tema desde storage
  Future<void> initTheme() async {
    emit(state.copyWith(status: ThemeStatus.loading));
    
    final result = await _repository.getThemeState();
    result.fold(
      (error) => emit(state.copyWith(
        status: ThemeStatus.loaded,
        themeMode: AppThemeMode.dark,
        isScientificMode: false,
      )),
      (themeState) => emit(state.copyWith(
        status: ThemeStatus.loaded,
        themeMode: themeState.themeMode,
        isScientificMode: themeState.isScientificMode,
      )),
    );
  }

  /// Cambia el modo del tema
  Future<void> setThemeMode(AppThemeMode mode) async {
    final newState = state.themeMode == mode 
        ? state 
        : state.copyWith(themeMode: mode);
    
    emit(newState);
    await _saveState();
  }

  /// Toggle entre claro y oscuro
  Future<void> toggleTheme() async {
    final newMode = state.themeMode == AppThemeMode.dark
        ? AppThemeMode.light
        : AppThemeMode.dark;
    
    await setThemeMode(newMode);
  }

  /// Toggle modo científico
  Future<void> toggleScientificMode() async {
    final newState = state.copyWith(
      isScientificMode: !state.isScientificMode,
    );
    emit(newState);
    await _saveState();
  }

  /// Guarda el estado en storage
  Future<void> _saveState() async {
    await _repository.saveThemeState(
      AppThemeState(
        themeMode: state.themeMode,
        isScientificMode: state.isScientificMode,
      ),
    );
  }
}
