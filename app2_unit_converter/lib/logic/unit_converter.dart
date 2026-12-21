/// Pure conversion logic (no Flutter imports) so it is easy to unit test.
class UnitConverter {
  UnitConverter._();

  /// Each unit maps to its size in the category's base unit
  /// (metre, kilogram, litre). Temperature is handled separately.
  static const Map<String, Map<String, double>> _factors = {
    'Length': {
      'Meter': 1,
      'Kilometer': 1000,
      'Centimeter': 0.01,
      'Mile': 1609.344,
      'Foot': 0.3048,
      'Inch': 0.0254,
    },
    'Mass': {
      'Kilogram': 1,
      'Gram': 0.001,
      'Pound': 0.45359237,
      'Ounce': 0.028349523125,
    },
    'Volume': {
      'Litre': 1,
      'Millilitre': 0.001,
      'Gallon (US)': 3.785411784,
      'Cup (US)': 0.2365882365,
    },
    'Temperature': {
      'Celsius': 0,
      'Fahrenheit': 0,
      'Kelvin': 0,
    },
  };

  static List<String> get categories => _factors.keys.toList();

  static List<String> unitsOf(String category) =>
      _factors[category]!.keys.toList();

  static double convert(
    String category,
    String from,
    String to,
    double value,
  ) {
    if (category == 'Temperature') return _convertTemperature(from, to, value);
    final factors = _factors[category]!;
    return value * factors[from]! / factors[to]!;
  }

  static double _convertTemperature(String from, String to, double value) {
    // Step 1: convert to Celsius.
    final double celsius;
    switch (from) {
      case 'Fahrenheit':
        celsius = (value - 32) * 5 / 9;
        break;
      case 'Kelvin':
        celsius = value - 273.15;
        break;
      default:
        celsius = value;
    }
    // Step 2: convert from Celsius to the target unit.
    switch (to) {
      case 'Fahrenheit':
        return celsius * 9 / 5 + 32;
      case 'Kelvin':
        return celsius + 273.15;
      default:
        return celsius;
    }
  }
}
