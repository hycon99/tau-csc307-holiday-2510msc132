import 'package:app2_unit_converter/logic/cgpa_calculator.dart';
import 'package:app2_unit_converter/logic/unit_converter.dart';
import 'package:app2_unit_converter/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('UnitConverter', () {
    test('1 kilometer is 1000 meters', () {
      expect(
        UnitConverter.convert('Length', 'Kilometer', 'Meter', 1),
        closeTo(1000, 1e-9),
      );
    });

    test('1 mile is about 1.609 kilometers', () {
      expect(
        UnitConverter.convert('Length', 'Mile', 'Kilometer', 1),
        closeTo(1.609344, 1e-6),
      );
    });

    test('1 kilogram is about 2.2046 pounds', () {
      expect(
        UnitConverter.convert('Mass', 'Kilogram', 'Pound', 1),
        closeTo(2.20462, 1e-4),
      );
    });

    test('1 litre is 1000 millilitres', () {
      expect(
        UnitConverter.convert('Volume', 'Litre', 'Millilitre', 1),
        closeTo(1000, 1e-9),
      );
    });

    test('100 Celsius is 212 Fahrenheit', () {
      expect(
        UnitConverter.convert('Temperature', 'Celsius', 'Fahrenheit', 100),
        closeTo(212, 1e-9),
      );
    });

    test('0 Celsius is 273.15 Kelvin', () {
      expect(
        UnitConverter.convert('Temperature', 'Celsius', 'Kelvin', 0),
        closeTo(273.15, 1e-9),
      );
    });
  });

  group('CgpaCalculator', () {
    test('returns 0 when there are no courses', () {
      expect(CgpaCalculator.cgpa([]), 0);
    });

    test('computes weighted CGPA', () {
      const courses = [
        Course(name: 'CSC 301', units: 3, grade: 'A'),
        Course(name: 'CSC 303', units: 2, grade: 'C'),
      ];
      // (3*5 + 2*3) / 5 = 4.2
      expect(CgpaCalculator.cgpa(courses), closeTo(4.2, 1e-9));
      expect(CgpaCalculator.totalUnits(courses), 5);
    });

    test('classifies a 3.6 CGPA as Second Class Upper', () {
      expect(CgpaCalculator.classification(3.6), 'Second Class Upper');
    });
  });

  testWidgets('app shows both tabs', (tester) async {
    await tester.pumpWidget(const SmartCalcApp());
    expect(find.text('Unit Converter'), findsOneWidget);
    expect(find.text('CGPA'), findsOneWidget);
  });
}
