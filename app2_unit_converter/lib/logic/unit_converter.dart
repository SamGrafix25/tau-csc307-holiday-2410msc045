const Map<String, List<String>> unitCategories = {
  'Length': ['Metres', 'Kilometres', 'Miles', 'Feet'],
  'Weight': ['Kilograms', 'Grams', 'Pounds'],
  'Temperature': ['Celsius', 'Fahrenheit', 'Kelvin'],
};

// Size of each unit in metres or kilograms
const Map<String, double> _factors = {
  'Metres': 1,
  'Kilometres': 1000,
  'Miles': 1609.344,
  'Feet': 0.3048,
  'Kilograms': 1,
  'Grams': 0.001,
  'Pounds': 0.45359237,
};

double toCelsius(double value, String unit) {
  if (unit == 'Fahrenheit') return (value - 32) * 5 / 9;
  if (unit == 'Kelvin') return value - 273.15;
  return value;
}

double convert(String category, double value, String from, String to) {
  if (category == 'Temperature') {
    final celsius = toCelsius(value, from);
    if (to == 'Fahrenheit') return celsius * 9 / 5 + 32;
    if (to == 'Kelvin') return celsius + 273.15;
    return celsius;
  }
  return value * _factors[from]! / _factors[to]!;
}
