import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:test/main.dart';

void main() {
  testWidgets('Checking all form logic', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    final textField = find.byKey(const Key('input_text_field'));
    final button = find.byKey(const Key('save_and_update_button'));

    expect(find.text('(nothing was saved for now)'), findsOneWidget);
    expect(find.text('Number of successful updates: 0'), findsOneWidget);

    await tester.enterText(textField, '123');
    await tester.tap(button);
    await tester.pump();

    expect(find.text('123'), findsNWidgets(2));
    expect(find.text('Number of successful updates: 1'), findsOneWidget);

    await tester.tap(button);
    await tester.pump();

    expect(find.textContaining('The value hasn\'t changed'), findsOneWidget);
    expect(find.text('Number of successful updates: 1'), findsOneWidget);

    await tester.enterText(textField, '456');
    await tester.tap(button);
    await tester.pump();

    expect(find.text('456'), findsNWidgets(2));
    expect(find.text('Number of successful updates: 2'), findsOneWidget);

    await tester.enterText(textField, '');
    await tester.tap(button);
    await tester.pump();

    expect(find.textContaining('Field shouldn\'t be empty'), findsOneWidget);
    expect(find.text('Number of successful updates: 2'), findsOneWidget);
  });
}