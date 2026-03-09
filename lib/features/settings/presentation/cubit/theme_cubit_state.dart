part of 'theme_cubit.dart';

/// Estados posibles del ThemeCubit
enum ThemeStatus {
  initial,
  loading,
  loaded,
  error;
}

/// Estado del ThemeCubit
class ThemeCubitState extends Equatable {
  const ThemeCubitState({
    this.status = ThemeStatus.initial,
    this.themeMode = AppThemeMode.dark,
    this.isScientificMode = false,
  });

  final ThemeStatus status;
  final AppThemeMode themeMode;
  final bool isScientificMode;

  ThemeCubitState copyWith({
    ThemeStatus? status,
    AppThemeMode? themeMode,
    bool? isScientificMode,
  }) {
    return ThemeCubitState(
      status: status ?? this.status,
      themeMode: themeMode ?? this.themeMode,
      isScientificMode: isScientificMode ?? this.isScientificMode,
    );
  }

  @override
  List<Object?> get props => [status, themeMode, isScientificMode];
}
