import 'package:equatable/equatable.dart';

/// Representa una operación en el historial
class HistoryEntry extends Equatable {
  const HistoryEntry({
    required this.id,
    required this.expression,
    required this.result,
    required this.timestamp,
  });

  final String id;
  final String expression;
  final String result;
  final DateTime timestamp;

  @override
  List<Object?> get props => [id, expression, result, timestamp];

  /// Convierte a JSON para persistencia
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'expression': expression,
      'result': result,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  /// Crea desde JSON
  factory HistoryEntry.fromJson(Map<String, dynamic> json) {
    return HistoryEntry(
      id: json['id'] as String,
      expression: json['expression'] as String,
      result: json['result'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }
}
