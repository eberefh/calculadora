import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/calculator_state.dart';
import '../../domain/entities/scientific_function.dart';
import '../../domain/usecases/calculate_operation.dart';
import '../../domain/usecases/scientific_operation.dart';

part 'calculator_cubit_state.dart';

/// Cubit que maneja el estado de la calculadora
/// 
/// Este Cubit sigue el patrón de Clean Architecture:
/// - La lógica de cálculo está en el caso de uso (UseCase)
/// - El Cubit solo orquestra el flujo y emite estados
class CalculatorCubit extends Cubit<CalculatorState> {
  CalculatorCubit({
    required CalculateOperation calculateOperation,
    required CalculateScientificFunction scientificOperation,
  })  : _calculateOperation = calculateOperation,
        _scientificOperation = scientificOperation,
        super(const CalculatorState());

  final CalculateOperation _calculateOperation;
  final CalculateScientificFunction _scientificOperation;

  /// Método cuando se presiona un dígito
  void onDigitPressed(String digit) {
    // Si hay error, limpiamos todo primero
    if (state.hasError) {
      emit(CalculatorState(displayValue: digit));
      return;
    }

    String newDisplayValue;

    if (state.waitingForSecondOperand) {
      // Primer dígito del segundo operando
      newDisplayValue = digit;
      emit(state.copyWith(
        displayValue: newDisplayValue,
        waitingForSecondOperand: false,
      ));
    } else {
      // Agregar dígito al operando actual
      if (state.displayValue == '0' && digit != '.') {
        newDisplayValue = digit;
      } else if (digit == '.' && state.displayValue.contains('.')) {
        // Ya hay un punto decimal, no hacer nada
        return;
      } else {
        // Limitar la cantidad de dígitos para evitar overflow
        if (state.displayValue.length >= 15) return;
        newDisplayValue = state.displayValue + digit;
      }
      emit(state.copyWith(displayValue: newDisplayValue));
    }
  }

  /// Método cuando se presiona un operador
  void onOperatorPressed(CalculatorOperator operator) {
    // Si hay error, limpiar
    if (state.hasError) {
      emit(const CalculatorState());
      return;
    }

    final inputValue = double.tryParse(state.displayValue) ?? 0;
    final formattedInput = _formatNumber(inputValue);

    if (state.operator == null || state.waitingForSecondOperand) {
      // Primer operador o cambiando operador
      emit(state.copyWith(
        firstOperand: inputValue,
        operator: operator,
        waitingForSecondOperand: true,
        history: '$formattedInput ${operator.symbol}',
      ));
    } else if (state.firstOperand != null) {
      // Operaciones encadenadas: calcular resultado parcial
      _calculateAndContinue(inputValue, operator);
    }
  }

  /// Calcula el resultado y continúa con el siguiente operador
  Future<void> _calculateAndContinue(double secondOperand, CalculatorOperator newOperator) async {
    final params = CalculateParams(
      firstOperand: state.firstOperand!,
      secondOperand: secondOperand,
      operator: state.operator!,
    );

    final result = await _calculateOperation.call(params);
    
    result.fold(
      (error) {
        emit(state.copyWith(
          hasError: true,
          errorMessage: error,
          displayValue: 'Error',
        ));
      },
      (value) {
        // Redondear para evitar errores de punto flotante
        final formattedValue = _formatResult(value);
        emit(state.copyWith(
          displayValue: formattedValue,
          firstOperand: value,
          operator: newOperator,
          waitingForSecondOperand: true,
          history: '$formattedValue ${newOperator.symbol}',
        ));
      },
    );
  }

  /// Método cuando se presiona el botón igual (=)
  Future<void> onEqualsPressed() async {
    if (state.operator == null || state.firstOperand == null) {
      return; // No hay operación pendiente
    }

    // Si ya esperamos el segundo operando y el usuario presiona =,
    // usamos el valor actual como segundo operando
    final secondOperand = state.waitingForSecondOperand
        ? double.tryParse(state.displayValue) ?? 0
        : double.tryParse(state.displayValue) ?? 0;

    final params = CalculateParams(
      firstOperand: state.firstOperand!,
      secondOperand: secondOperand,
      operator: state.operator!,
    );

    final result = await _calculateOperation.call(params);

    result.fold(
      (error) {
        emit(state.copyWith(
          hasError: true,
          errorMessage: error,
          displayValue: 'Error',
          history: '${_formatNumber(state.firstOperand!)} ${state.operator?.symbol} ${_formatNumber(secondOperand)} =',
        ));
      },
      (value) {
        final formattedValue = _formatResult(value);
        emit(state.copyWith(
          displayValue: formattedValue,
          firstOperand: null,
          clearOperator: true,
          waitingForSecondOperand: false,
          history: '${_formatNumber(state.firstOperand!)} ${state.operator?.symbol} ${_formatNumber(secondOperand)} =',
        ));
      },
    );
  }

  /// Formatea el resultado para evitar errores de punto flotante
  String _formatResult(double value) {
    if (value == value.roundToDouble() && value.abs() < 1e15) {
      // Es un número entero
      return value.toInt().toString();
    } else if (value.toString().length > 15) {
      // Redondear a 10 decimales si es muy largo
      return value.toStringAsFixed(10).replaceAll(RegExp(r'0+$'), '').replaceAll(RegExp(r'\.$'), '');
    }
    return value.toString();
  }

  /// Formatea un número para mostrar (sin decimales si es entero)
  String _formatNumber(double value) {
    if (value == value.roundToDouble() && value.abs() < 1e15) {
      return value.toInt().toString();
    }
    return value.toString();
  }

  /// Método cuando se presiona el botón C (limpiar todo)
  void onClearPressed() {
    emit(const CalculatorState());
  }

  /// Método cuando se presiona el botón ⌫ (borrar último dígito)
  void onBackspacePressed() {
    if (state.hasError) {
      emit(const CalculatorState());
      return;
    }

    if (state.displayValue.length <= 1 || 
        (state.displayValue.length == 2 && state.displayValue.startsWith('-'))) {
      emit(state.copyWith(displayValue: '0'));
    } else {
      emit(state.copyWith(
        displayValue: state.displayValue.substring(0, state.displayValue.length - 1),
      ));
    }
  }

  /// Método cuando se presiona el botón ± (cambiar signo)
  void onToggleSignPressed() {
    if (state.hasError) {
      emit(const CalculatorState());
      return;
    }

    if (state.displayValue == '0') return;

    final value = double.tryParse(state.displayValue) ?? 0;
    final newValue = -value;
    
    String newDisplayValue;
    if (newValue == newValue.roundToDouble() && newValue.abs() < 1e15) {
      newDisplayValue = newValue.toInt().toString();
    } else {
      newDisplayValue = newValue.toString();
    }

    emit(state.copyWith(displayValue: newDisplayValue));
  }

  /// Método cuando se presiona el botón % (porcentaje)
  void onPercentPressed() {
    if (state.hasError) {
      emit(const CalculatorState());
      return;
    }

    final value = double.tryParse(state.displayValue) ?? 0;
    final newValue = value / 100;
    
    String newDisplayValue;
    if (newValue == newValue.roundToDouble() && newValue.abs() < 1e15) {
      newDisplayValue = newValue.toInt().toString();
    } else {
      newDisplayValue = newValue.toString();
      // Limitar decimales
      if (newDisplayValue.length > 15) {
        newDisplayValue = newValue.toStringAsFixed(10)
            .replaceAll(RegExp(r'0+$'), '')
            .replaceAll(RegExp(r'\.$'), '');
      }
    }

    emit(state.copyWith(displayValue: newDisplayValue));
  }

  /// Método para funciones científicas
  Future<void> onScientificFunctionPressed(ScientificFunction function) async {
    if (state.hasError && function != ScientificFunction.neg) {
      emit(const CalculatorState());
      return;
    }

    final value = double.tryParse(state.displayValue) ?? 0;

    // Funciones especiales que no requieren cálculo
    if (function == ScientificFunction.pi) {
      emit(state.copyWith(
        displayValue: _formatResult(3.141592653589793),
        history: 'π',
      ));
      return;
    }
    
    if (function == ScientificFunction.e) {
      emit(state.copyWith(
        displayValue: _formatResult(2.718281828459045),
        history: 'e',
      ));
      return;
    }

    final params = ScientificParams(
      value: value,
      function: function,
    );

    final result = await _scientificOperation.call(params);

    result.fold(
      (error) {
        emit(state.copyWith(
          hasError: true,
          errorMessage: error,
          displayValue: 'Error',
        ));
      },
      (resultValue) {
        final formattedValue = _formatResult(resultValue);
        emit(state.copyWith(
          displayValue: formattedValue,
          history: '${function.displaySymbol}($value)',
        ));
      },
    );
  }

  /// Inserta un valor desde la memoria
  void insertMemoryValue(double value) {
    final formattedValue = _formatResult(value);
    emit(state.copyWith(
      displayValue: formattedValue,
      waitingForSecondOperand: false,
    ));
  }
}
