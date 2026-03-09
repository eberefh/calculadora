part of 'memory_cubit.dart';

/// Estados posibles del MemoryCubit
enum MemoryStatus {
  initial,
  loading,
  loaded,
  error;
}

/// Estado del MemoryCubit
class MemoryCubitState extends Equatable {
  const MemoryCubitState({
    this.status = MemoryStatus.initial,
    this.memory = const CalculatorMemory(),
  });

  final MemoryStatus status;
  final CalculatorMemory memory;

  MemoryCubitState copyWith({
    MemoryStatus? status,
    CalculatorMemory? memory,
  }) {
    return MemoryCubitState(
      status: status ?? this.status,
      memory: memory ?? this.memory,
    );
  }

  @override
  List<Object?> get props => [status, memory];
}
