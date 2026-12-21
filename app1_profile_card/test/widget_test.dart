import 'package:app1_profile_card/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows the student name and toggles dark mode', (tester) async {
    await tester.pumpWidget(const ProfileCardApp());

    expect(find.text('Muritala Fawas Ayomide'), findsOneWidget);

    await tester.tap(find.byType(Switch));
    await tester.pump();

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.themeMode, ThemeMode.dark);
  });
}
