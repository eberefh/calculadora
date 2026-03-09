import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:calculadora/features/calculator/domain/entities/calculator_state.dart';
import 'package:calculadora/features/calculator/domain/usecases/calculate_operation.dart';
import 'package:calculadora/features/calculator/domain/usecases/scientific_operation.dart';
import 'package:calculadora/features/calculator/presentation/cubit/calculator_cubit.dart';

// Mock classes
class MockCalculateOperation extends Mock implements CalculateOperation {}

class MockCalculateScientificFunction extends Mock
    implements CalculateScientificFunction {}

void main() {
  late CalculatorCubit calculatorCubit;
  late MockCalculateOperation mockCalculateOperation;
  late MockCalculateScientificFunction mockScientificOperation;

  setUp(() {
    mockCalculateOperation = MockCalculateOperation();
    mockScientificOperation = MockCalculateScientificFunction();
    calculatorCubit = CalculatorCubit(
      calculateOperation: mockCalculateOperation,
      scientificOperation: mockScientificOperation,
    );
  });

  tearDown(() {
    calculatorCubit.close();
  });

  group('CalculatorCubit', () {
    test('initial state should be CalculatorState with displayValue "0"', () {
      expect(calculatorCubit.state.displayValue, '0');
      expect(calculatorCubit.state.firstOperand, isNull);
      expect(calculatorCubit.state.operator, isNull);
      expect(calculatorCubit.state.waitingForSecondOperand, false);
    });

    test('onDigitPressed should update displayValue', () {
      calculatorCubit.onDigitPressed('5');
      expect(calculatorCubit.state.displayValue, '5');
    });

    test('onDigitPressed should append digits', () {
      calculatorCubit.onDigitPressed('5');
      calculatorCubit.onDigitPressed('3');
      expect(calculatorCubit.state.displayValue, '53');
    });

    test('onClearPressed should reset state', () {
      calculatorCubit.onDigitPressed('5');
      calculatorCubit.onClearPressed();
      expect(calculatorCubit.state.displayValue, '0');
      expect(calculatorCubit.state.firstOperand, isNull);
    });

    test('onOperatorPressed should set firstOperand and operator', () {
      calculatorCubit.onDigitPressed('5');
      calculatorCubit.onOperatorPressed(CalculatorOperator.addition);

      expect(calculatorCubit.state.firstOperand, 5);
      expect(calculatorCubit.state.operator, CalculatorOperator.addition);
      expect(calculatorCubit.state.waitingForSecondOperand, true);
    });

    test('onBackspacePressed should remove last digit', () {
      calculatorCubit.onDigitPressed('5');
      calculatorCubit.onDigitPressed('3');
      calculatorCubit.onBackspacePressed();
      expect(calculatorCubit.state.displayValue, '5');
    });

    test('onToggleSignPressed should change sign', () {
      calculatorCubit.onDigitPressed('5');
      calculatorCubit.onToggleSignPressed();
      expect(calculatorCubit.state.displayValue, '-5');
    });

    test('onPercentPressed should calculate percentage', () {
      calculatorCubit.onDigitPressed('5');
      calculatorCubit.onPercentPressed();
      expect(calculatorCubit.state.displayValue, '0.05');
    });

    test('insertMemoryValue should insert value from memory', () {
      calculatorCubit.insertMemoryValue(42);
      expect(calculatorCubit.state.displayValue, '42');
    });

    test('should handle decimal input', () {
      calculatorCubit.onDigitPressed('5');
      calculatorCubit.onDigitPressed('.');
      calculatorCubit.onDigitPressed('5');
      expect(calculatorCubit.state.displayValue, '5.5');
    });

    test('should not add multiple decimal points', () {
      calculatorCubit.onDigitPressed('5');
      calculatorCubit.onDigitPressed('.');
      calculatorCubit.onDigitPressed('5');
      calculatorCubit.onDigitPressed('.'); // Should be ignored
      calculatorCubit.onDigitPressed('5');
      expect(calculatorCubit.state.displayValue, '5.55');
    });
  });

  group('CalculatorOperator', () {
    test('addition symbol is +', () {
      expect(CalculatorOperator.addition.symbol, '+');
    });

    test('subtraction symbol is -', () {
      expect(CalculatorOperator.subtraction.symbol, '-');
    });

    test('multiplication symbol is ×', () {
      expect(CalculatorOperator.multiplication.symbol, '×');
    });

    test('division symbol is ÷', () {
      expect(CalculatorOperator.division.symbol, '÷');
    });
  });
}
