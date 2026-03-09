import 'package:equatable/equatable.dart';

/// Enum que representa los operadores disponibles en la calculadora
enum CalculatorOperator {
  addition('+'),
  subtraction('-'),
  multiplication('×'),
  division('÷');

  const CalculatorOperator(this.symbol);
  
  final String symbol;
}

/// Estado de la calculadora
/// Representa el estado actual de la calculadora en cualquier momento
class CalculatorState extends Equatable {
  const CalculatorState({
    this.displayValue = '0',
    this.firstOperand,
    this.operator,
    this.waitingForSecondOperand = false,
    this.history = '',
    this.hasError = false,
    this.errorMessage,
  });

  /// Valor que se muestra en pantalla
  final String displayValue;
  
  /// Primer operando (antes del operador)
  final double? firstOperand;
  
  /// Operador seleccionado
  final CalculatorOperator? operator;
  
  /// Indica si estamos esperando el segundo operando
  final bool waitingForSecondOperand;
  
  /// Historial de la operación actual
  final String history;
  
  /// Indica si hay un error
  final bool hasError;
  
  /// Mensaje de error (si hay)
  final String? errorMessage;

  /// Constructor copia con copyWith
  CalculatorState copyWith({
    String? displayValue,
    double? firstOperand,
    CalculatorOperator? operator,
    bool? waitingForSecondOperand,
    String? history,
    bool? hasError,
    String? errorMessage,
    bool clearFirstOperand = false,
    bool clearOperator = false,
    bool clearError = false,
  }) {
    return CalculatorState(
      displayValue: displayValue ?? this.displayValue,
      firstOperand: clearFirstOperand ? null : (firstOperand ?? this.firstOperand),
      operator: clearOperator ? null : (operator ?? this.operator),
      waitingForSecondOperand: waitingForSecondOperand ?? this.waitingForSecondOperand,
      history: history ?? this.history,
      hasError: clearError ? false : (hasError ?? this.hasError),
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  /// Verifica si la calculadora está en estado inicial
  bool get isInitial => 
      displayValue == '0' && 
      firstOperand == null && 
      operator == null && 
      !waitingForSecondOperand;

  @override
  List<Object?> get props => [
    displayValue, 
    firstOperand, 
    operator, 
    waitingForSecondOperand, 
    history,
    hasError,
    errorMessage,
  ];
}
