import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

/// Tipos de botones de la calculadora
enum CalculatorButtonType {
  number,
  operator,
  function,
  equals,
}

/// Modelo de botón para la calculadora
class CalculatorButton {
  final String? label;
  final IconData? icon;
  final CalculatorButtonType type;
  final VoidCallback? onPressed;
  final bool isWide;

  const CalculatorButton({
    this.label,
    this.icon,
    required this.type,
    this.onPressed,
    this.isWide = false,
  });
}

/// Widget de botón individual de la calculadora
class CalculatorButtonWidget extends StatelessWidget {
  const CalculatorButtonWidget({
    super.key,
    required this.button,
  });

  final CalculatorButton button;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(6),
      child: Material(
        color: _getBackgroundColor(),
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: button.onPressed,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            alignment: Alignment.center,
            child: button.icon != null
                ? Icon(
                    button.icon,
                    size: 28,
                    color: _getTextColor(),
                  )
                : Text(
                    button.label ?? '',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w500,
                      color: _getTextColor(),
                    ),
                  ),
          ),
        ),
      ),
    );
  }

  Color _getBackgroundColor() {
    switch (button.type) {
      case CalculatorButtonType.number:
        return AppTheme.numberButtonColor;
      case CalculatorButtonType.operator:
        return AppTheme.operatorButtonColor;
      case CalculatorButtonType.function:
        return AppTheme.functionButtonColor;
      case CalculatorButtonType.equals:
        return AppTheme.equalsButtonColor;
    }
  }

  Color _getTextColor() {
    switch (button.type) {
      case CalculatorButtonType.number:
        return Colors.white;
      case CalculatorButtonType.operator:
        return Colors.white;
      case CalculatorButtonType.function:
        return Colors.black87;
      case CalculatorButtonType.equals:
        return Colors.white;
    }
  }
}
