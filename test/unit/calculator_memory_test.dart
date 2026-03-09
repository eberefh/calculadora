import 'package:flutter_test/flutter_test.dart';
import 'package:calculadora/features/calculator/domain/entities/calculator_memory.dart';

void main() {
  group('CalculatorMemory', () {
    test('initial state should be empty', () {
      const memory = CalculatorMemory();
      
      expect(memory.value, 0);
      expect(memory.isEmpty, true);
    });

    test('withValue should set value and mark as not empty', () {
      const memory = CalculatorMemory();
      final newMemory = memory.withValue(10);
      
      expect(newMemory.value, 10);
      expect(newMemory.isEmpty, false);
    });

    test('clear should reset to empty', () {
      final memory = const CalculatorMemory().withValue(50);
      final clearedMemory = memory.clear();
      
      expect(clearedMemory.value, 0);
      expect(clearedMemory.isEmpty, true);
    });

    test('add should add to existing value', () {
      const memory = CalculatorMemory();
      final newMemory = memory.add(10).add(5);
      
      expect(newMemory.value, 15);
      expect(newMemory.isEmpty, false);
    });

    test('subtract should subtract from existing value', () {
      final memory = const CalculatorMemory().withValue(20);
      final newMemory = memory.subtract(8);
      
      expect(newMemory.value, 12);
      expect(newMemory.isEmpty, false);
    });

    test('should serialize to JSON correctly', () {
      final memory = const CalculatorMemory().withValue(42);
      final json = memory.toJson();
      
      expect(json['value'], 42);
      expect(json['isEmpty'], false);
    });

    test('should deserialize from JSON correctly', () {
      final json = {'value': 42.0, 'isEmpty': false};
      final memory = CalculatorMemory.fromJson(json);
      
      expect(memory.value, 42);
      expect(memory.isEmpty, false);
    });
  });
}
