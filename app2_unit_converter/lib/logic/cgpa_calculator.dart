import '../models/course.dart';

const Map<String, int> gradePoints = {
  'A': 5, 'B': 4, 'C': 3, 'D': 2, 'E': 1, 'F': 0,
};

int totalUnits(List<Course> courses) =>
    courses.fold(0, (sum, course) => sum + course.units);

int totalPoints(List<Course> courses) => courses.fold(
      0,
      (sum, course) => sum + course.units * gradePoints[course.grade]!,
    );

double calculateCgpa(List<Course> courses) {
  final units = totalUnits(courses);
  return units == 0 ? 0 : totalPoints(courses) / units;
}

String classOfDegree(double cgpa) {
  // Round first, so the class matches the number on screen
  final value = double.parse(cgpa.toStringAsFixed(2));
  if (value >= 4.5) return 'First Class';
  if (value >= 3.5) return 'Second Class Upper';
  if (value >= 2.4) return 'Second Class Lower';
  if (value >= 1.5) return 'Third Class';
  if (value >= 1.0) return 'Pass';
  return 'Fail';
}