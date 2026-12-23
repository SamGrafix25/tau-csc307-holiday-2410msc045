import 'package:app2_unit_converter/logic/cgpa_calculator.dart';
import 'package:app2_unit_converter/logic/unit_converter.dart';
import 'package:app2_unit_converter/models/course.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('converts metres to kilometres', () {
    expect(convert('Length', 1000, 'Metres', 'Kilometres'), 1);
  });

  test('converts kilograms to grams', () {
    expect(convert('Weight', 2, 'Kilograms', 'Grams'), closeTo(2000, 0.001));
  });

  test('converts Celsius to Fahrenheit', () {
    expect(convert('Temperature', 100, 'Celsius', 'Fahrenheit'), 212);
  });

  test('calculates a weighted CGPA', () {
    final courses = [
      Course()
        ..units = 3
        ..grade = 'A',
      Course()
        ..units = 2
        ..grade = 'C',
    ];
    expect(calculateCgpa(courses), closeTo(4.2, 0.001));
  });

  test('returns zero when there are no courses', () {
    expect(calculateCgpa([]), 0);
  });
}
