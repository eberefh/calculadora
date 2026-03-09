part of 'calculator_cubit.dart';

/// Estados posibles del CalculatorCubit
enum CalculatorStatus {
  initial,
  calculating,
  result,
  error;
}

/// Extensión para helpers de status
extension CalculatorStatusX on CalculatorStatus {
  bool get isInitial => this == CalculatorStatus.initial;
  bool get isCalculating => this == CalculatorStatus.calculating;
  bool get isResult => this == CalculatorStatus.result;
  bool get isError => this == CalculatorStatus.error;
}
