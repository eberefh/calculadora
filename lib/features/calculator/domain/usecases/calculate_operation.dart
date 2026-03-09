import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../entities/calculator_state.dart';

/// Caso de uso para realizar operaciones aritméticas
class CalculateOperation implements UseCase<double, CalculateParams> {
  @override
  Future<Either<String, double>> call(CalculateParams params) async {
    try {
      final result = _performCalculation(
        params.firstOperand,
        params.secondOperand,
        params.operator,
      );
      return Right(result);
    } catch (e) {
      return Left(e.toString());
    }
  }

  double _performCalculation(
    double firstOperand, 
    double secondOperand, 
    CalculatorOperator operator,
  ) {
    switch (operator) {
      case CalculatorOperator.addition:
        return firstOperand + secondOperand;
      case CalculatorOperator.subtraction:
        return firstOperand - secondOperand;
      case CalculatorOperator.multiplication:
        return firstOperand * secondOperand;
      case CalculatorOperator.division:
        if (secondOperand == 0) {
          throw Exception('Cannot divide by zero');
        }
        return firstOperand / secondOperand;
    }
  }
}

/// Parámetros para el caso de uso de cálculo
class CalculateParams extends Equatable {
  const CalculateParams({
    required this.firstOperand,
    required this.secondOperand,
    required this.operator,
  });

  final double firstOperand;
  final double secondOperand;
  final CalculatorOperator operator;

  @override
  List<Object?> get props => [firstOperand, secondOperand, operator];
}

/// Clase base para todos los casos de uso
abstract class UseCase<T, Params> {
  Future<Either<String, T>> call(Params params);
}

/// Parámetros vacíos para casos de uso que no requieren parámetros
class NoParams extends Equatable {
  const NoParams();

  @override
  List<Object?> get props => [];
}
