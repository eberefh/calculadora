import 'package:flutter_test/flutter_test.dart';
import 'package:calculadora/features/calculator/domain/entities/calculator_state.dart';
import 'package:calculadora/features/calculator/domain/usecases/calculate_operation.dart';

void main() {
  late CalculateOperation useCase;

  setUp(() {
    useCase = CalculateOperation();
  });

  group('CalculateOperation', () {
    test('should add two numbers correctly', () async {
      const params = CalculateParams(
        firstOperand: 5,
        secondOperand: 3,
        operator: CalculatorOperator.addition,
      );

      final result = await useCase.call(params);

      expect(result.isRight(), true);
      result.fold(
        (error) => fail('Should not return error'),
        (value) => expect(value, 8),
      );
    });

    test('should subtract two numbers correctly', () async {
      const params = CalculateParams(
        firstOperand: 10,
        secondOperand: 4,
        operator: CalculatorOperator.subtraction,
      );

      final result = await useCase.call(params);

      expect(result.isRight(), true);
      result.fold(
        (error) => fail('Should not return error'),
        (value) => expect(value, 6),
      );
    });

    test('should multiply two numbers correctly', () async {
      const params = CalculateParams(
        firstOperand: 6,
        secondOperand: 7,
        operator: CalculatorOperator.multiplication,
      );

      final result = await useCase.call(params);

      expect(result.isRight(), true);
      result.fold(
        (error) => fail('Should not return error'),
        (value) => expect(value, 42),
      );
    });

    test('should divide two numbers correctly', () async {
      const params = CalculateParams(
        firstOperand: 20,
        secondOperand: 4,
        operator: CalculatorOperator.division,
      );

      final result = await useCase.call(params);

      expect(result.isRight(), true);
      result.fold(
        (error) => fail('Should not return error'),
        (value) => expect(value, 5),
      );
    });

    test('should return error when dividing by zero', () async {
      const params = CalculateParams(
        firstOperand: 10,
        secondOperand: 0,
        operator: CalculatorOperator.division,
      );

      final result = await useCase.call(params);

      expect(result.isLeft(), true);
      result.fold(
        (error) => expect(error.contains('zero'), true),
        (value) => fail('Should return error'),
      );
    });

    test('should handle decimal results', () async {
      const params = CalculateParams(
        firstOperand: 7,
        secondOperand: 2,
        operator: CalculatorOperator.division,
      );

      final result = await useCase.call(params);

      expect(result.isRight(), true);
      result.fold(
        (error) => fail('Should not return error'),
        (value) => expect(value, 3.5),
      );
    });

    test('should handle negative numbers', () async {
      const params = CalculateParams(
        firstOperand: -5,
        secondOperand: 3,
        operator: CalculatorOperator.addition,
      );

      final result = await useCase.call(params);

      expect(result.isRight(), true);
      result.fold(
        (error) => fail('Should not return error'),
        (value) => expect(value, -2),
      );
    });
  });
}
