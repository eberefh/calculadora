import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/calculator_memory.dart';
import '../../domain/repositories/settings_repository.dart';

part 'memory_cubit_state.dart';

/// Cubit para manejar la memoria de la calculadora
class MemoryCubit extends Cubit<MemoryCubitState> {
  MemoryCubit({required SettingsRepository repository})
      : _repository = repository,
        super(const MemoryCubitState());

  final SettingsRepository _repository;

  /// Inicializa la memoria desde storage
  Future<void> initMemory() async {
    emit(state.copyWith(status: MemoryStatus.loading));
    
    final result = await _repository.getMemory();
    result.fold(
      (error) => emit(state.copyWith(
        status: MemoryStatus.loaded,
        memory: const CalculatorMemory(),
      )),
      (memory) => emit(state.copyWith(
        status: MemoryStatus.loaded,
        memory: memory,
      )),
    );
  }

  /// M+ (Memory Add): Suma el valor actual a la memoria
  Future<void> memoryAdd(double value) async {
    final newMemory = state.memory.add(value);
    emit(state.copyWith(memory: newMemory));
    await _repository.saveMemory(newMemory);
  }

  /// M- (Memory Subtract): Resta el valor actual de la memoria
  Future<void> memorySubtract(double value) async {
    final newMemory = state.memory.subtract(value);
    emit(state.copyWith(memory: newMemory));
    await _repository.saveMemory(newMemory);
  }

  /// MR (Memory Recall): Recupera el valor de la memoria
  double? memoryRecall() {
    if (state.memory.isEmpty) return null;
    return state.memory.value;
  }

  /// MC (Memory Clear): Limpia la memoria
  Future<void> memoryClear() async {
    final newMemory = state.memory.clear();
    emit(state.copyWith(memory: newMemory));
    await _repository.saveMemory(newMemory);
  }
}
