import 'package:flutter_test/flutter_test.dart';
import 'package:calculadora/features/calculator/domain/entities/calculator_state.dart';

void main() {
  group('CalculatorState', () {
    test('initial state should have default values', () {
      const state = CalculatorState();
      
      expect(state.displayValue, '0');
      expect(state.firstOperand, isNull);
      expect(state.operator, isNull);
      expect(state.waitingForSecondOperand, false);
      expect(state.history, '');
      expect(state.hasError, false);
      expect(state.errorMessage, isNull);
    });

    test('copyWith should update specific fields', () {
      const state = CalculatorState(displayValue: '5');
      final newState = state.copyWith(
        firstOperand: 5,
        operator: CalculatorOperator.addition,
      );
      
      expect(newState.displayValue, '5');
      expect(newState.firstOperand, 5);
      expect(newState.operator, CalculatorOperator.addition);
    });

    test('copyWith with clearFirstOperand should set to null', () {
      const state = CalculatorState(firstOperand: 10);
      final newState = state.copyWith(clearFirstOperand: true);
      
      expect(newState.firstOperand, isNull);
    });

    test('isInitial should return true for default state', () {
      const state = CalculatorState();
      expect(state.isInitial, true);
    });

    test('isInitial should return false when displayValue is not 0', () {
      const state = CalculatorState(displayValue: '5');
      expect(state.isInitial, false);
    });
  });

  group('CalculatorOperator', () {
    test('addition should have symbol +', () {
      expect(CalculatorOperator.addition.symbol, '+');
    });

    test('subtraction should have symbol -', () {
      expect(CalculatorOperator.subtraction.symbol, '-');
    });

    test('multiplication should have symbol ×', () {
      expect(CalculatorOperator.multiplication.symbol, '×');
    });

    test('division should have symbol ÷', () {
      expect(CalculatorOperator.division.symbol, '÷');
    });
  });
}
