/// A single course entered by the user.
class Course {
  const Course({required this.name, required this.units, required this.grade});

  final String name;
  final int units;
  final String grade;

  int get gradePoint => CgpaCalculator.gradePoints[grade] ?? 0;
}

/// CGPA logic on the common Nigerian 5.0 scale.
class CgpaCalculator {
  CgpaCalculator._();

  static const Map<String, int> gradePoints = {
    'A': 5,
    'B': 4,
    'C': 3,
    'D': 2,
    'E': 1,
    'F': 0,
  };

  static int totalUnits(List<Course> courses) =>
      courses.fold(0, (sum, c) => sum + c.units);

  static double cgpa(List<Course> courses) {
    final units = totalUnits(courses);
    if (units == 0) return 0;
    final points = courses.fold<int>(0, (sum, c) => sum + c.units * c.gradePoint);
    return points / units;
  }

  static String classification(double cgpa) {
    if (cgpa >= 4.5) return 'First Class';
    if (cgpa >= 3.5) return 'Second Class Upper';
    if (cgpa >= 2.4) return 'Second Class Lower';
    if (cgpa >= 1.5) return 'Third Class';
    return 'Pass';
  }
}
