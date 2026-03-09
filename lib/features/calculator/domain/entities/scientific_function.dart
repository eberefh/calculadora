/// Enum que representa las funciones científicas disponibles
enum ScientificFunction {
  // Trigonometría
  sin('sin', 'Seno'),
  cos('cos', 'Coseno'),
  tan('tan', 'Tangente'),

  // Potencia y raíz
  sqrt('√', 'Raíz cuadrada'),
  pow('x^y', 'Potencia'),

  // Logaritmos
  log('log', 'Logaritmo base 10'),
  ln('ln', 'Logaritmo natural'),

  // Constantes
  pi('π', 'Pi'),
  e('e', 'Número e'),

  // Otros
  factorial('n!', 'Factorial'),
  inverse('1/x', 'Inverso'),
  squared('x²', 'Cuadrado'),
  cubed('x³', 'Cubo'),
  abs('|x|', 'Valor absoluto'),
  percent('%', 'Porcentaje'),
  neg('±', 'Cambiar signo');

  const ScientificFunction(this.symbol, this.label);

  final String symbol;
  final String label;

  /// Obtiene el símbolo para display
  String get displaySymbol => symbol;

  /// Obtiene la etiqueta para tooltip
  String get displayLabel => label;
}
