import 'dart:math' as math;
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../entities/scientific_function.dart';

/// Caso de uso para funciones científicas
class CalculateScientificFunction implements UseCase<double, ScientificParams> {
  @override
  Future<Either<String, double>> call(ScientificParams params) async {
    try {
      final result = _calculate(params.value, params.function);
      return Right(result);
    } catch (e) {
      return Left(e.toString());
    }
  }

  double _calculate(double value, ScientificFunction function) {
    switch (function) {
      case ScientificFunction.sin:
        return _sin(value);
      case ScientificFunction.cos:
        return _cos(value);
      case ScientificFunction.tan:
        return _tan(value);
      case ScientificFunction.sqrt:
        if (value < 0) throw Exception('Cannot calculate square root of negative number');
        return math.sqrt(value);
      case ScientificFunction.pow:
        // Para pow necesitamos un segundo valor, pero por simplicidad
        // usaremos x^2
        return value * value;
      case ScientificFunction.log:
        if (value <= 0) throw Exception('Logarithm of non-positive number');
        return math.log(value) / math.ln10;
      case ScientificFunction.ln:
        if (value <= 0) throw Exception('Natural logarithm of non-positive number');
        return math.log(value);
      case ScientificFunction.pi:
        return math.pi;
      case ScientificFunction.e:
        return math.e;
      case ScientificFunction.factorial:
        return _factorial(value.toInt()).toDouble();
      case ScientificFunction.inverse:
        if (value == 0) throw Exception('Cannot divide by zero');
        return 1 / value;
      case ScientificFunction.squared:
        return value * value;
      case ScientificFunction.cubed:
        return value * value * value;
      case ScientificFunction.abs:
        return value.abs();
      case ScientificFunction.percent:
        return value / 100;
      case ScientificFunction.neg:
        return -value;
    }
  }

  // Funciones trigonométricas en grados
  double _sin(double degrees) {
    return math.sin(degrees * math.pi / 180);
  }

  double _cos(double degrees) {
    return math.cos(degrees * math.pi / 180);
  }

  double _tan(double degrees) {
    final cosValue = math.cos(degrees * math.pi / 180);
    if (cosValue.abs() < 1e-10) {
      throw Exception('Tangent undefined at this angle');
    }
    return math.tan(degrees * math.pi / 180);
  }

  int _factorial(int n) {
    if (n < 0) throw Exception('Factorial of negative number');
    if (n > 170) throw Exception('Factorial too large');
    if (n == 0 || n == 1) return 1;
    
    int result = 1;
    for (int i = 2; i <= n; i++) {
      result *= i;
    }
    return result;
  }
}

/// Parámetros para funciones científicas
class ScientificParams extends Equatable {
  const ScientificParams({
    required this.value,
    required this.function,
  });

  final double value;
  final ScientificFunction function;

  @override
  List<Object?> get props => [value, function];
}

/// Clase base para todos los casos de uso
abstract class UseCase<T, Params> {
  Future<Either<String, T>> call(Params params);
}
