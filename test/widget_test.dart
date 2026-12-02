import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab_assignment_practice/main.dart';

void main() {
  testWidgets('12 and 34.2 in parallel = 8.88 ohm', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Total resistor: 0.0 ohm.'), findsOneWidget);
    await tester.enterText(find.byType(TextField).at(0), '12');
    await tester.enterText(find.byType(TextField).at(1), '34.2');
    await tester.tap(find.text('Calculate'));
    await tester.pump();
    expect(find.text('Total resistor: 8.88 ohm.'), findsOneWidget);
    await tester.tap(find.text('Clear'));
    await tester.pump();
    expect(find.text('Total resistor: 0.0 ohm.'), findsOneWidget);
  });
}
