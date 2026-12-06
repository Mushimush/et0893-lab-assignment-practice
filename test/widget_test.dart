import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab_assignment_practice/main.dart';

Future<void> calc(WidgetTester tester, String r1, String r2) async {
  await tester.enterText(find.byType(TextField).at(0), r1);
  await tester.enterText(find.byType(TextField).at(1), r2);
  await tester.tap(find.text('Calculate'));
  await tester.pump();
}

void main() {
  testWidgets('12 and 34.2 in parallel = 8.88 ohm, then Clear', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Total resistance: 0.00 ohm'), findsOneWidget);
    await calc(tester, '12', '34.2');
    expect(find.text('Total resistance: 8.88 ohm'), findsOneWidget);
    await tester.tap(find.text('Clear'));
    await tester.pump();
    expect(find.text('Total resistance: 0.00 ohm'), findsOneWidget);
  });

  testWidgets('empty box shows a message', (tester) async {
    await tester.pumpWidget(const MyApp());
    await calc(tester, '12', '');
    expect(find.text('Please key in both values'), findsOneWidget);
  });

  testWidgets('not a number or 0 shows a message, no crash', (tester) async {
    await tester.pumpWidget(const MyApp());
    await calc(tester, 'abc', '34.2');
    expect(find.text('Please key in numbers bigger than 0'), findsOneWidget);
    expect(find.text('Total resistance: 0.00 ohm'), findsOneWidget);
  });
}
