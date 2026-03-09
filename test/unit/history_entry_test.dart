import 'package:flutter_test/flutter_test.dart';
import 'package:calculadora/features/calculator/domain/entities/history_entry.dart';

void main() {
  group('HistoryEntry', () {
    test('should create entry with all fields', () {
      final timestamp = DateTime(2024, 1, 15, 10, 30);
      final entry = HistoryEntry(
        id: 'test-id',
        expression: '5 + 3',
        result: '8',
        timestamp: timestamp,
      );
      
      expect(entry.id, 'test-id');
      expect(entry.expression, '5 + 3');
      expect(entry.result, '8');
      expect(entry.timestamp, timestamp);
    });

    test('should serialize to JSON correctly', () {
      final entry = HistoryEntry(
        id: 'test-id',
        expression: '5 + 3',
        result: '8',
        timestamp: DateTime(2024, 1, 15, 10, 30),
      );
      
      final json = entry.toJson();
      
      expect(json['id'], 'test-id');
      expect(json['expression'], '5 + 3');
      expect(json['result'], '8');
      expect(json['timestamp'], contains('2024-01-15'));
    });

    test('should deserialize from JSON correctly', () {
      final json = {
        'id': 'test-id',
        'expression': '10 - 4',
        'result': '6',
        'timestamp': '2024-01-15T10:30:00.000',
      };
      
      final entry = HistoryEntry.fromJson(json);
      
      expect(entry.id, 'test-id');
      expect(entry.expression, '10 - 4');
      expect(entry.result, '6');
      expect(entry.timestamp.year, 2024);
    });

    test('props should return all fields for Equatable', () {
      final timestamp = DateTime(2024, 1, 15);
      final entry1 = HistoryEntry(
        id: 'id1',
        expression: '5 + 3',
        result: '8',
        timestamp: timestamp,
      );
      final entry2 = HistoryEntry(
        id: 'id1',
        expression: '5 + 3',
        result: '8',
        timestamp: timestamp,
      );
      
      expect(entry1, equals(entry2));
    });
  });
}
