import 'package:equatable/equatable.dart';

/// Representa la memoria de la calculadora
class CalculatorMemory extends Equatable {
  const CalculatorMemory({
    this.value = 0.0,
    this.isEmpty = true,
  });

  final double value;
  final bool isEmpty;

  /// Crea una instancia con valor
  CalculatorMemory withValue(double newValue) {
    return CalculatorMemory(
      value: newValue,
      isEmpty: false,
    );
  }

  /// Limpia la memoria
  CalculatorMemory clear() {
    return const CalculatorMemory();
  }

  /// Suma un valor a la memoria
  CalculatorMemory add(double addend) {
    return CalculatorMemory(
      value: value + addend,
      isEmpty: false,
    );
  }

  /// Resta un valor a la memoria
  CalculatorMemory subtract(double subtrahend) {
    return CalculatorMemory(
      value: value - subtrahend,
      isEmpty: false,
    );
  }

  @override
  List<Object?> get props => [value, isEmpty];

  /// Convierte a JSON para persistencia
  Map<String, dynamic> toJson() {
    return {
      'value': value,
      'isEmpty': isEmpty,
    };
  }

  /// Crea desde JSON
  factory CalculatorMemory.fromJson(Map<String, dynamic> json) {
    return CalculatorMemory(
      value: (json['value'] as num).toDouble(),
      isEmpty: json['isEmpty'] as bool,
    );
  }
}
