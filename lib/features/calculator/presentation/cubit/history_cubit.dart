import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:uuid/uuid.dart';
import '../../domain/entities/history_entry.dart';
import '../../domain/repositories/settings_repository.dart';

part 'history_cubit_state.dart';

/// Cubit para manejar el historial de operaciones
class HistoryCubit extends Cubit<HistoryCubitState> {
  HistoryCubit({required SettingsRepository repository})
      : _repository = repository,
        _uuid = const Uuid(),
        super(const HistoryCubitState());

  final SettingsRepository _repository;
  final Uuid _uuid;

  /// Inicializa el historial desde storage
  Future<void> initHistory() async {
    emit(state.copyWith(status: HistoryStatus.loading));
    
    final result = await _repository.getHistory();
    result.fold(
      (error) => emit(state.copyWith(
        status: HistoryStatus.loaded,
        entries: [],
      )),
      (entries) => emit(state.copyWith(
        status: HistoryStatus.loaded,
        entries: entries,
      )),
    );
  }

  /// Agrega una entrada al historial
  Future<void> addEntry(String expression, String result) async {
    final entry = HistoryEntry(
      id: _uuid.v4(),
      expression: expression,
      result: result,
      timestamp: DateTime.now(),
    );

    // Actualizar estado local primero
    final updatedEntries = [entry, ...state.entries];
    
    // Limitar a 50 items
    if (updatedEntries.length > 50) {
      updatedEntries.removeRange(50, updatedEntries.length);
    }
    
    emit(state.copyWith(entries: updatedEntries));
    
    // Persistir
    await _repository.addHistoryEntry(entry);
  }

  /// Elimina una entrada del historial
  Future<void> deleteEntry(String id) async {
    final updatedEntries = state.entries
        .where((entry) => entry.id != id)
        .toList();
    
    emit(state.copyWith(entries: updatedEntries));
    await _repository.deleteHistoryEntry(id);
  }

  /// Limpia todo el historial
  Future<void> clearHistory() async {
    emit(state.copyWith(entries: []));
    await _repository.clearHistory();
  }

  /// Restaura una entrada del historial (la pone en el display)
  String? restoreEntry(String id) {
    try {
      final entry = state.entries.firstWhere((e) => e.id == id);
      return entry.expression.isNotEmpty ? entry.expression : entry.result;
    } catch (_) {
      return null;
    }
  }
}
