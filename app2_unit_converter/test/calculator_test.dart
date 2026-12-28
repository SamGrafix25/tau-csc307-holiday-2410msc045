import 'package:app2_unit_converter/logic/cgpa_calculator.dart';
import 'package:app2_unit_converter/logic/unit_converter.dart';
import 'package:app2_unit_converter/models/course.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final courses = [
    Course()
      ..units = 3
      ..grade = 'A',
    Course()
      ..units = 2
      ..grade = 'C',
  ];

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
    expect(calculateCgpa(courses), closeTo(4.2, 0.001));
  });

  test('returns zero when there are no courses', () {
    expect(calculateCgpa([]), 0);
  });

  test('adds up total units and grade points', () {
    expect(totalUnits(courses), 5);
    expect(totalPoints(courses), 21);
  });

  test('gives the correct class of degree', () {
    expect(classOfDegree(4.5), 'First Class');
    expect(classOfDegree(4.2), 'Second Class Upper');
    expect(classOfDegree(0.5), 'Fail');
  });
}
