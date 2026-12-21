/// Formats a converted value: no trailing zeros, scientific notation for
/// very large or very small numbers.
String formatNumber(double value) {
  if (value == 0) return '0';
  final abs = value.abs();
  if (abs >= 1e9 || abs < 1e-4) return value.toStringAsExponential(4);
  var text = value.toStringAsFixed(6);
  text = text.replaceAll(RegExp(r'0+$'), '');
  text = text.replaceAll(RegExp(r'\.$'), '');
  return text;
}
