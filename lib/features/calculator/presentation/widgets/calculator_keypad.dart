import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/calculator_state.dart';
import 'calculator_button.dart';

/// Widget que contiene todos los botones de la calculadora
class CalculatorKeypad extends StatelessWidget {
  const CalculatorKeypad({
    super.key,
    required this.onDigitPressed,
    required this.onOperatorPressed,
    required this.onEqualsPressed,
    required this.onClearPressed,
    required this.onBackspacePressed,
    required this.onToggleSignPressed,
    required this.onPercentPressed,
  });

  final void Function(String) onDigitPressed;
  final void Function(CalculatorOperator) onOperatorPressed;
  final VoidCallback onEqualsPressed;
  final VoidCallback onClearPressed;
  final VoidCallback onBackspacePressed;
  final VoidCallback onToggleSignPressed;
  final VoidCallback onPercentPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppTheme.backgroundColor,
      child: Column(
        children: [
          // Fila 1: ⌫ C ± ÷
          _buildRow([
            CalculatorButton(
              icon: Icons.backspace_outlined,
              type: CalculatorButtonType.function,
              onPressed: onBackspacePressed,
            ),
            CalculatorButton(
              label: 'C',
              type: CalculatorButtonType.function,
              onPressed: onClearPressed,
            ),
            CalculatorButton(
              label: '±',
              type: CalculatorButtonType.function,
              onPressed: onToggleSignPressed,
            ),
            CalculatorButton(
              label: '÷',
              type: CalculatorButtonType.operator,
              onPressed: () => onOperatorPressed(CalculatorOperator.division),
            ),
          ]),
          // Fila 2: 7 8 9 ×
          _buildRow([
            CalculatorButton(
              label: '7',
              type: CalculatorButtonType.number,
              onPressed: () => onDigitPressed('7'),
            ),
            CalculatorButton(
              label: '8',
              type: CalculatorButtonType.number,
              onPressed: () => onDigitPressed('8'),
            ),
            CalculatorButton(
              label: '9',
              type: CalculatorButtonType.number,
              onPressed: () => onDigitPressed('9'),
            ),
            CalculatorButton(
              label: '×',
              type: CalculatorButtonType.operator,
              onPressed: () => onOperatorPressed(CalculatorOperator.multiplication),
            ),
          ]),
          // Fila 3: 4 5 6 -
          _buildRow([
            CalculatorButton(
              label: '4',
              type: CalculatorButtonType.number,
              onPressed: () => onDigitPressed('4'),
            ),
            CalculatorButton(
              label: '5',
              type: CalculatorButtonType.number,
              onPressed: () => onDigitPressed('5'),
            ),
            CalculatorButton(
              label: '6',
              type: CalculatorButtonType.number,
              onPressed: () => onDigitPressed('6'),
            ),
            CalculatorButton(
              label: '-',
              type: CalculatorButtonType.operator,
              onPressed: () => onOperatorPressed(CalculatorOperator.subtraction),
            ),
          ]),
          // Fila 4: 1 2 3 +
          _buildRow([
            CalculatorButton(
              label: '1',
              type: CalculatorButtonType.number,
              onPressed: () => onDigitPressed('1'),
            ),
            CalculatorButton(
              label: '2',
              type: CalculatorButtonType.number,
              onPressed: () => onDigitPressed('2'),
            ),
            CalculatorButton(
              label: '3',
              type: CalculatorButtonType.number,
              onPressed: () => onDigitPressed('3'),
            ),
            CalculatorButton(
              label: '+',
              type: CalculatorButtonType.operator,
              onPressed: () => onOperatorPressed(CalculatorOperator.addition),
            ),
          ]),
          // Fila 5: 0 . =
          _buildRow([
            CalculatorButton(
              label: '0',
              type: CalculatorButtonType.number,
              onPressed: () => onDigitPressed('0'),
              isWide: true,
            ),
            CalculatorButton(
              label: '.',
              type: CalculatorButtonType.number,
              onPressed: () => onDigitPressed('.'),
            ),
            CalculatorButton(
              label: '=',
              type: CalculatorButtonType.equals,
              onPressed: onEqualsPressed,
            ),
          ]),
        ],
      ),
    );
  }

  Widget _buildRow(List<CalculatorButton> buttons) {
    return Expanded(
      child: Row(
        children: buttons
            .map((button) => Expanded(
                  flex: button.isWide ? 2 : 1,
                  child: CalculatorButtonWidget(button: button),
                ))
            .toList(),
      ),
    );
  }
}
