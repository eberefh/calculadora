import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

/// Widget que muestra el display de la calculadora
class CalculatorDisplay extends StatelessWidget {
  const CalculatorDisplay({
    super.key,
    required this.displayValue,
    this.history = '',
  });

  final String displayValue;
  final String history;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      decoration: const BoxDecoration(
        color: AppTheme.surfaceColor,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // Historial de la operación
          if (history.isNotEmpty)
            Text(
              history,
              style: const TextStyle(
                fontSize: 20,
                color: AppTheme.secondaryTextColor,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          const SizedBox(height: 8),
          // Valor actual
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerRight,
            child: Text(
              displayValue,
              style: const TextStyle(
                fontSize: 64,
                fontWeight: FontWeight.w300,
                color: AppTheme.primaryTextColor,
              ),
              maxLines: 1,
            ),
          ),
        ],
      ),
    );
  }
}
