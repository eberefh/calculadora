import 'package:flutter_test/flutter_test.dart';
import 'package:calculadora/features/calculator/domain/entities/scientific_function.dart';
import 'package:calculadora/features/calculator/domain/usecases/scientific_operation.dart';

void main() {
  late CalculateScientificFunction useCase;

  setUp(() {
    useCase = CalculateScientificFunction();
  });

  group('CalculateScientificFunction', () {
    test('should calculate sin correctly', () async {
      final params = ScientificParams(
        value: 0,
        function: ScientificFunction.sin,
      );

      final result = await useCase.call(params);

      expect(result.isRight(), true);
      result.fold(
        (error) => fail('Should not return error'),
        (value) => expect(value, closeTo(0, 0.001)),
      );
    });

    test('should calculate cos correctly', () async {
      final params = ScientificParams(
        value: 0,
        function: ScientificFunction.cos,
      );

      final result = await useCase.call(params);

      expect(result.isRight(), true);
      result.fold(
        (error) => fail('Should not return error'),
        (value) => expect(value, closeTo(1, 0.001)),
      );
    });

    test('should calculate sqrt correctly', () async {
      final params = ScientificParams(
        value: 16,
        function: ScientificFunction.sqrt,
      );

      final result = await useCase.call(params);

      expect(result.isRight(), true);
      result.fold(
        (error) => fail('Should not return error'),
        (value) => expect(value, 4),
      );
    });

    test('should return error for negative sqrt', () async {
      final params = ScientificParams(
        value: -16,
        function: ScientificFunction.sqrt,
      );

      final result = await useCase.call(params);

      expect(result.isLeft(), true);
    });

    test('should calculate squared correctly', () async {
      final params = ScientificParams(
        value: 5,
        function: ScientificFunction.squared,
      );

      final result = await useCase.call(params);

      expect(result.isRight(), true);
      result.fold(
        (error) => fail('Should not return error'),
        (value) => expect(value, 25),
      );
    });

    test('should calculate cubed correctly', () async {
      final params = ScientificParams(
        value: 3,
        function: ScientificFunction.cubed,
      );

      final result = await useCase.call(params);

      expect(result.isRight(), true);
      result.fold(
        (error) => fail('Should not return error'),
        (value) => expect(value, 27),
      );
    });

    test('should calculate factorial correctly', () async {
      final params = ScientificParams(
        value: 5,
        function: ScientificFunction.factorial,
      );

      final result = await useCase.call(params);

      expect(result.isRight(), true);
      result.fold(
        (error) => fail('Should not return error'),
        (value) => expect(value, 120),
      );
    });

    test('should calculate inverse correctly', () async {
      final params = ScientificParams(
        value: 4,
        function: ScientificFunction.inverse,
      );

      final result = await useCase.call(params);

      expect(result.isRight(), true);
      result.fold(
        (error) => fail('Should not return error'),
        (value) => expect(value, 0.25),
      );
    });

    test('should return error for inverse of zero', () async {
      final params = ScientificParams(
        value: 0,
        function: ScientificFunction.inverse,
      );

      final result = await useCase.call(params);

      expect(result.isLeft(), true);
    });

    test('should return pi for pi function', () async {
      final params = ScientificParams(
        value: 0,
        function: ScientificFunction.pi,
      );

      final result = await useCase.call(params);

      expect(result.isRight(), true);
      result.fold(
        (error) => fail('Should not return error'),
        (value) => expect(value, closeTo(3.14159, 0.00001)),
      );
    });

    test('should return e for e function', () async {
      final params = ScientificParams(
        value: 0,
        function: ScientificFunction.e,
      );

      final result = await useCase.call(params);

      expect(result.isRight(), true);
      result.fold(
        (error) => fail('Should not return error'),
        (value) => expect(value, closeTo(2.71828, 0.00001)),
      );
    });

    test('should calculate abs correctly', () async {
      final params = ScientificParams(
        value: -5,
        function: ScientificFunction.abs,
      );

      final result = await useCase.call(params);

      expect(result.isRight(), true);
      result.fold(
        (error) => fail('Should not return error'),
        (value) => expect(value, 5),
      );
    });

    test('should negate correctly', () async {
      final params = ScientificParams(
        value: 5,
        function: ScientificFunction.neg,
      );

      final result = await useCase.call(params);

      expect(result.isRight(), true);
      result.fold(
        (error) => fail('Should not return error'),
        (value) => expect(value, -5),
      );
    });

    test('should calculate percent correctly', () async {
      final params = ScientificParams(
        value: 50,
        function: ScientificFunction.percent,
      );

      final result = await useCase.call(params);

      expect(result.isRight(), true);
      result.fold(
        (error) => fail('Should not return error'),
        (value) => expect(value, 0.5),
      );
    });
  });

  group('ScientificFunction', () {
    test('sin should have correct symbol', () {
      expect(ScientificFunction.sin.displaySymbol, 'sin');
    });

    test('sqrt should have correct symbol', () {
      expect(ScientificFunction.sqrt.displaySymbol, '√');
    });

    test('pi should have correct label', () {
      expect(ScientificFunction.pi.displayLabel, 'Pi');
    });
  });
}
