import 'package:dartz/dartz.dart';
import '../../../../core/theme/app_theme_state.dart';
import '../../domain/entities/calculator_memory.dart';
import '../../domain/entities/history_entry.dart';
import '../../domain/repositories/settings_repository.dart';
import '../datasources/local_datasource.dart';

/// Implementación del repositorio de settings
class SettingsRepositoryImpl implements SettingsRepository {
  SettingsRepositoryImpl({required this.localDataSource});

  final LocalDataSource localDataSource;

  @override
  Future<Either<String, AppThemeState>> getThemeState() async {
    try {
      final result = await localDataSource.getThemeState();
      return Right(result);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, void>> saveThemeState(AppThemeState state) async {
    try {
      await localDataSource.saveThemeState(state);
      return const Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, List<HistoryEntry>>> getHistory() async {
    try {
      final result = await localDataSource.getHistory();
      return Right(result);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, void>> addHistoryEntry(HistoryEntry entry) async {
    try {
      await localDataSource.addHistoryEntry(entry);
      return const Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, void>> clearHistory() async {
    try {
      await localDataSource.clearHistory();
      return const Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, void>> deleteHistoryEntry(String id) async {
    try {
      await localDataSource.deleteHistoryEntry(id);
      return const Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, CalculatorMemory>> getMemory() async {
    try {
      final result = await localDataSource.getMemory();
      return Right(result);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, void>> saveMemory(CalculatorMemory memory) async {
    try {
      await localDataSource.saveMemory(memory);
      return const Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }
}
