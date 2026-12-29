import 'package:flutter_test/flutter_test.dart';

import '../lib/calculator.dart';

void main() {
  //GIVEN
  //WHEN
  //THEN
  group("Test case for calculation", (){

    test("GIVEN TWO NUMBER WHEN ADD, THEN RETURNS SUM OF TWO NUMBER ", (){
      final calculator = Calculator();

      int result = calculator.add(10, 5);

      expect(result, 15);
    });


    test("GIVEN TWO NUMBER WHEN SUB, THEN RETURNS DIFFERENCE OF TWO NUMBER ", (){
      final calculator = Calculator();
      int result = calculator.sub(10, 5);
      expect(result, 5);
    });


    test("GIVEN TWO NUMBER WHEN MUL, THEN RETURNS PRODUCT OF TWO NUMBER ", (){
      final calculator = Calculator();
      int result = calculator.mul(10, 5);
      expect(result, 50);
    });


    test("GIVEN TWO NUMBER WHEN DIV, THEN RETURNS DIVISION OF TWO NUMBER ", (){
      final calculator = Calculator();
      double result = calculator.div(10, 5);
      expect(result, 2);
    });

  });



}