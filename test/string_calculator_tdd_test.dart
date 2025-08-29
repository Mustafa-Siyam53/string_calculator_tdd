import 'package:string_calculator_tdd/string_calculator_tdd.dart';
import 'package:test/test.dart';

void main() {
  group('StringCalculator', () {
    late StringCalculator calc;

    setUp(() {
      calc = StringCalculator();
    });

    test('returns 0 for empty string', () {
      expect(calc.add(""), equals(0));
    });

    test('returns number itself for single number', () {
      expect(calc.add("1"), equals(1));
    });

    test('returns sum for two numbers', () {
      expect(calc.add("1,2"), equals(3));
    });

    test('returns sum for multiple numbers', () {
      expect(calc.add("1,2,3,4"), equals(10));
    });

    test('handles newline as delimiter', () {
      expect(calc.add("1\n2,3"), equals(6));
    });

    test('supports custom delimiter ;', () {
      expect(calc.add("//;\n1;2"), equals(3));
    });

    test('throws exception on negative numbers', () {
      expect(
          () => calc.add("1,-2,-5"),
          throwsA(predicate(
              (e) => e.toString().contains("Negatives not allowed"))));
    });

    test('ignores numbers greater than 1000', () {
      expect(calc.add("2,1001"), equals(2));
    });

    test('supports custom delimiter of any length', () {
      expect(calc.add("//[***]\n1***2***3"), equals(6));
    });

    test('supports multiple custom delimiters', () {
      expect(calc.add("//[*][%]\n1*2%3"), equals(6));
    });

    test('supports multiple delimiters with variable length', () {
      expect(calc.add("//[**][%%]\n1**2%%3"), equals(6));
    });

    test('tracks number of times add() is called', () {
      calc.add("1,2");
      calc.add("3,4");
      expect(calc.getCalledCount(), equals(2));
    });
  });
}
