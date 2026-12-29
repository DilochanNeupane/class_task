// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:task_1/calculator_screen.dart';

void main() {
  group("Calculatory Screen", (){
    testWidgets('GIVEN calculator screen WHEN user enters two number and click on add THEN return sum of two number', (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(home: CalculatorScreen()));

      await tester.enterText(find.byKey(Key("firstNumber")), "10");
      await tester.enterText(find.byKey(Key("secondNumber")), "5");
      await tester.tap(find.byKey(Key("addNumbers")));
      await tester.pump();

      expect(find.text('Result : 15'), findsOneWidget);

    });
  });


}


