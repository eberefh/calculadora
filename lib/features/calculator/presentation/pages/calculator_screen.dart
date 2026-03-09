import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/calculator_state.dart';
import '../cubit/calculator_cubit.dart';
import '../cubit/history_cubit.dart';
import '../cubit/memory_cubit.dart';
import '../../../settings/presentation/cubit/theme_cubit.dart';
import '../widgets/calculator_display.dart';
import '../widgets/scientific_keypad.dart';
import 'about_screen.dart';

/// Pantalla principal de la calculadora con animaciones
class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _onButtonTapDown(TapDownDetails details) {
    _animationController.forward();
  }

  void _onButtonTapUp(TapUpDetails details) {
    _animationController.reverse();
  }

  void _onButtonTapCancel() {
    _animationController.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeCubitState>(
      builder: (context, themeState) {
        final isDark = themeState.themeMode.label == 'Oscuro';

        return Scaffold(
          backgroundColor: isDark ? AppTheme.backgroundColor : Colors.grey[100],
          body: SafeArea(
            child: Column(
              children: [
                // App Bar
                _buildAppBar(context, themeState),
                // Display
                Expanded(
                  flex: 2,
                  child: BlocBuilder<CalculatorCubit, CalculatorState>(
                    builder: (context, state) {
                      return AnimatedSwitcher(
                        duration: const Duration(milliseconds: 200),
                        child: CalculatorDisplay(
                          key: ValueKey(state.displayValue),
                          displayValue: state.displayValue,
                          history: state.history,
                        ),
                      );
                    },
                  ),
                ),
                // Keypad - Siempre modo científico por ahora
                Expanded(flex: 4, child: _buildScientificKeypad(context)),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildAppBar(BuildContext context, ThemeCubitState themeState) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Botón de historial
          IconButton(
            icon: const Icon(Icons.history, color: Colors.white70),
            onPressed: () => _showHistoryDrawer(context),
          ),
          // Título
          const Text(
            'Calculadora',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 18,
              fontWeight: FontWeight.w500,
            ),
          ),
          // Botones ocultos por ahora (para futuro)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // BotónAcerca de
              IconButton(
                icon: const Icon(Icons.info_outline, color: Colors.white70),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const AboutScreen()),
                  );
                },
                tooltip: 'Acerca de',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildScientificKeypad(BuildContext context) {
    return BlocBuilder<MemoryCubit, MemoryCubitState>(
      builder: (context, memoryState) {
        return AnimatedBuilder(
          animation: _scaleAnimation,
          builder: (context, child) {
            return Transform.scale(scale: _scaleAnimation.value, child: child);
          },
          child: GestureDetector(
            onTapDown: _onButtonTapDown,
            onTapUp: _onButtonTapUp,
            onTapCancel: _onButtonTapCancel,
            child: ScientificKeypad(
              hasMemory: !memoryState.memory.isEmpty,
              onDigitPressed: (digit) {
                context.read<CalculatorCubit>().onDigitPressed(digit);
              },
              onOperatorPressed: (op) {
                context.read<CalculatorCubit>().onOperatorPressed(op);
              },
              onEqualsPressed: () => _onEqualsPressed(context),
              onClearPressed: () {
                context.read<CalculatorCubit>().onClearPressed();
              },
              onBackspacePressed: () {
                context.read<CalculatorCubit>().onBackspacePressed();
              },
              onToggleSignPressed: () {
                context.read<CalculatorCubit>().onToggleSignPressed();
              },
              onPercentPressed: () {
                context.read<CalculatorCubit>().onPercentPressed();
              },
              onScientificFunctionPressed: (func) {
                context.read<CalculatorCubit>().onScientificFunctionPressed(
                  func,
                );
              },
              onMemoryAdd: () {
                final value =
                    double.tryParse(
                      context.read<CalculatorCubit>().state.displayValue,
                    ) ??
                    0;
                context.read<MemoryCubit>().memoryAdd(value);
              },
              onMemorySubtract: () {
                final value =
                    double.tryParse(
                      context.read<CalculatorCubit>().state.displayValue,
                    ) ??
                    0;
                context.read<MemoryCubit>().memorySubtract(value);
              },
              onMemoryRecall: () {
                final value = context.read<MemoryCubit>().memoryRecall();
                if (value != null) {
                  context.read<CalculatorCubit>().insertMemoryValue(value);
                }
              },
              onMemoryClear: () {
                context.read<MemoryCubit>().memoryClear();
              },
            ),
          ),
        );
      },
    );
  }

  void _onEqualsPressed(BuildContext context) {
    final cubit = context.read<CalculatorCubit>();
    final state = cubit.state;

    // Guardar en historial antes de calcular
    if (state.firstOperand != null && state.operator != null) {
      final expression =
          '${state.firstOperand} ${state.operator!.symbol} ${state.displayValue}';
      context.read<HistoryCubit>().addEntry(expression, state.displayValue);
    }

    cubit.onEqualsPressed();
  }

  void _showHistoryDrawer(BuildContext context) {
    Scaffold.of(context).openEndDrawer();
  }
}

/// Pantalla completa con el drawer de historial
class CalculatorScreenWithDrawer extends StatelessWidget {
  const CalculatorScreenWithDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      endDrawer: _buildHistoryDrawer(context),
      body: const CalculatorScreen(),
    );
  }

  Widget _buildHistoryDrawer(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.85,
      color: AppTheme.surfaceColor,
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Historial',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.delete_outline, color: Colors.white70),
                  onPressed: () {
                    context.read<HistoryCubit>().clearHistory();
                  },
                  tooltip: 'Limpiar Historial',
                ),
              ],
            ),
          ),
          const Divider(color: Colors.white24),
          // Lista de historial
          Expanded(
            child: BlocBuilder<HistoryCubit, HistoryCubitState>(
              builder: (context, state) {
                if (state.entries.isEmpty) {
                  return const Center(
                    child: Text(
                      'No hay historial',
                      style: TextStyle(color: Colors.white54),
                    ),
                  );
                }

                return ListView.builder(
                  itemCount: state.entries.length,
                  itemBuilder: (context, index) {
                    final entry = state.entries[index];
                    return Dismissible(
                      key: Key(entry.id),
                      background: Container(
                        color: Colors.red,
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.only(right: 16),
                        child: const Icon(Icons.delete, color: Colors.white),
                      ),
                      onDismissed: (_) {
                        context.read<HistoryCubit>().deleteEntry(entry.id);
                      },
                      child: ListTile(
                        title: Text(
                          entry.expression,
                          style: const TextStyle(color: Colors.white70),
                        ),
                        subtitle: Text(
                          entry.result,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        trailing: Text(
                          _formatTime(entry.timestamp),
                          style: const TextStyle(color: Colors.white38),
                        ),
                        onTap: () {
                          // Restaurar del historial
                          final value = context
                              .read<HistoryCubit>()
                              .restoreEntry(entry.id);
                          if (value != null) {
                            // Parsear y poner en la calculadora
                            Navigator.pop(context);
                          }
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime dateTime) {
    final hour = dateTime.hour.toString().padLeft(2, '0');
    final minute = dateTime.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }
}
