import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/calculator_state.dart';
import '../../domain/entities/scientific_function.dart';
import 'calculator_button.dart';

/// Widget que contiene todos los botones de la calculadora científica
class ScientificKeypad extends StatelessWidget {
  const ScientificKeypad({
    super.key,
    required this.onDigitPressed,
    required this.onOperatorPressed,
    required this.onEqualsPressed,
    required this.onClearPressed,
    required this.onBackspacePressed,
    required this.onToggleSignPressed,
    required this.onPercentPressed,
    required this.onScientificFunctionPressed,
    required this.onMemoryAdd,
    required this.onMemorySubtract,
    required this.onMemoryRecall,
    required this.onMemoryClear,
    this.hasMemory = false,
  });

  final void Function(String) onDigitPressed;
  final void Function(CalculatorOperator) onOperatorPressed;
  final VoidCallback onEqualsPressed;
  final VoidCallback onClearPressed;
  final VoidCallback onBackspacePressed;
  final VoidCallback onToggleSignPressed;
  final VoidCallback onPercentPressed;
  final void Function(ScientificFunction) onScientificFunctionPressed;
  final VoidCallback onMemoryAdd;
  final VoidCallback onMemorySubtract;
  final VoidCallback onMemoryRecall;
  final VoidCallback onMemoryClear;
  final bool hasMemory;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppTheme.backgroundColor,
      child: Column(
        children: [
          // Memoria row - 8% del espacio
          Expanded(
            flex: 8,
            child: _MemoryRowWidget(
              hasMemory: hasMemory,
              onMemoryAdd: onMemoryAdd,
              onMemorySubtract: onMemorySubtract,
              onMemoryRecall: onMemoryRecall,
              onMemoryClear: onMemoryClear,
            ),
          ),
          // Scientific functions row 1 - 10%
          Expanded(
            flex: 10,
            child: _ScientificRow1Widget(
              onScientificFunctionPressed: onScientificFunctionPressed,
            ),
          ),
          // Scientific functions row 2 - 10%
          Expanded(
            flex: 10,
            child: _ScientificRow2Widget(
              onScientificFunctionPressed: onScientificFunctionPressed,
            ),
          ),
          // Main keypad - 72% del espacio
          Expanded(
            flex: 72,
            child: _MainKeypadWidget(
              onDigitPressed: onDigitPressed,
              onOperatorPressed: onOperatorPressed,
              onEqualsPressed: onEqualsPressed,
              onClearPressed: onClearPressed,
              onBackspacePressed: onBackspacePressed,
              onToggleSignPressed: onToggleSignPressed,
              onPercentPressed: onPercentPressed,
            ),
          ),
        ],
      ),
    );
  }
}

/// Widget para la fila de memoria (sin Flexible interno)
class _MemoryRowWidget extends StatelessWidget {
  const _MemoryRowWidget({
    required this.hasMemory,
    required this.onMemoryAdd,
    required this.onMemorySubtract,
    required this.onMemoryRecall,
    required this.onMemoryClear,
  });

  final bool hasMemory;
  final VoidCallback onMemoryAdd;
  final VoidCallback onMemorySubtract;
  final VoidCallback onMemoryRecall;
  final VoidCallback onMemoryClear;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _buildMemoryButton('MC', onMemoryClear)),
        Expanded(child: _buildMemoryButton('MR', onMemoryRecall)),
        Expanded(child: _buildMemoryButton('M+', onMemoryAdd)),
        Expanded(child: _buildMemoryButton('M-', onMemorySubtract)),
      ],
    );
  }

  Widget _buildMemoryButton(String label, VoidCallback onPressed) {
    final enabled = label == 'MC' || label == 'MR' ? hasMemory : true;
    return Padding(
      padding: const EdgeInsets.all(4),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: enabled ? onPressed : null,
          borderRadius: BorderRadius.circular(8),
          child: Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: enabled
                    ? AppTheme.functionButtonColor
                    : AppTheme.functionButtonColor.withValues(alpha: 0.3),
              ),
            ),
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: enabled
                    ? AppTheme.functionButtonColor
                    : AppTheme.functionButtonColor.withValues(alpha: 0.3),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Widget para la primera fila de funciones científicas
class _ScientificRow1Widget extends StatelessWidget {
  const _ScientificRow1Widget({required this.onScientificFunctionPressed});

  final void Function(ScientificFunction) onScientificFunctionPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _buildScientificButton(ScientificFunction.sin)),
        Expanded(child: _buildScientificButton(ScientificFunction.cos)),
        Expanded(child: _buildScientificButton(ScientificFunction.tan)),
        Expanded(child: _buildScientificButton(ScientificFunction.sqrt)),
        Expanded(child: _buildScientificButton(ScientificFunction.pow)),
      ],
    );
  }

  Widget _buildScientificButton(ScientificFunction func) {
    return Padding(
      padding: const EdgeInsets.all(4),
      child: Material(
        color: AppTheme.functionButtonColor.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(8),
        child: InkWell(
          onTap: () => onScientificFunctionPressed(func),
          borderRadius: BorderRadius.circular(8),
          child: Container(
            alignment: Alignment.center,
            child: Text(
              func.displaySymbol,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: Colors.white70,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Widget para la segunda fila de funciones científicas
class _ScientificRow2Widget extends StatelessWidget {
  const _ScientificRow2Widget({required this.onScientificFunctionPressed});

  final void Function(ScientificFunction) onScientificFunctionPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _buildScientificButton(ScientificFunction.log)),
        Expanded(child: _buildScientificButton(ScientificFunction.ln)),
        Expanded(child: _buildScientificButton(ScientificFunction.factorial)),
        Expanded(child: _buildScientificButton(ScientificFunction.inverse)),
        Expanded(child: _buildScientificButton(ScientificFunction.cubed)),
      ],
    );
  }

  Widget _buildScientificButton(ScientificFunction func) {
    return Padding(
      padding: const EdgeInsets.all(4),
      child: Material(
        color: AppTheme.functionButtonColor.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(8),
        child: InkWell(
          onTap: () => onScientificFunctionPressed(func),
          borderRadius: BorderRadius.circular(8),
          child: Container(
            alignment: Alignment.center,
            child: Text(
              func.displaySymbol,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: Colors.white70,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Widget para el keypad principal
class _MainKeypadWidget extends StatelessWidget {
  const _MainKeypadWidget({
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
    return Column(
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
