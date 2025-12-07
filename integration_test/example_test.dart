import 'package:flutter_test/flutter_test.dart';
import 'package:patrol/patrol.dart';

import 'package:test/main.dart';

void main() {
  patrolTest(
    'Checking all form logic',
    ($) async {
      await $.pumpWidgetAndSettle(
        const MyApp()
      );

      expect($('(nothing was saved for now)'), findsOneWidget);
      expect($('Number of successful updates: 0'), findsOneWidget);

      await $(#input_text_field).enterText('123');
      await $(#save_and_update_button).tap();
      await $.pump();

      expect($('123'), findsNWidgets(2));
      expect($('Number of successful updates: 1'), findsOneWidget);

      await $(#save_and_update_button).tap();
      await $.pump();

      expect($('The value hasn\'t changed'), findsOneWidget);
      expect($('Number of successful updates: 1'), findsOneWidget);

      await $(#input_text_field).enterText('456');
      await $(#save_and_update_button).tap();
      await $.pump();

      expect($('456'), findsNWidgets(2));
      expect($('Number of successful updates: 2'), findsOneWidget);

      await $(#input_text_field).enterText('');
      await $(#save_and_update_button).tap();
      await $.pump();

      expect($('Field shouldn\'t be empty'), findsOneWidget);
      expect($('Number of successful updates: 2'), findsOneWidget);
    },
  );
}