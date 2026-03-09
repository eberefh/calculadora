import 'package:dartz/dartz.dart';
import '../../../../core/theme/app_theme_state.dart';
import '../../domain/entities/calculator_memory.dart';
import '../../domain/entities/history_entry.dart';

/// Repositorio abstracto para settings
abstract class SettingsRepository {
  /// Obtiene el estado del tema
  Future<Either<String, AppThemeState>> getThemeState();
  
  /// Guarda el estado del tema
  Future<Either<String, void>> saveThemeState(AppThemeState state);
  
  /// Obtiene el historial
  Future<Either<String, List<HistoryEntry>>> getHistory();
  
  /// Guarda una entrada en el historial
  Future<Either<String, void>> addHistoryEntry(HistoryEntry entry);
  
  /// Limpia el historial
  Future<Either<String, void>> clearHistory();
  
  /// Elimina una entrada del historial
  Future<Either<String, void>> deleteHistoryEntry(String id);
  
  /// Obtiene la memoria
  Future<Either<String, CalculatorMemory>> getMemory();
  
  /// Guarda la memoria
  Future<Either<String, void>> saveMemory(CalculatorMemory memory);
}
