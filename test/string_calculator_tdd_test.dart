import 'package:string_calculator_tdd/string_calculator_tdd.dart';
import 'package:test/expect.dart';
import 'package:test/scaffolding.dart';

void main() {
  final calc = StringCalculator();

  test('empty string returns 0', () {
    expect(calc.add(''), 0);
  });

  test('single number returns itself', () {
    expect(calc.add('1'), 1);
  });

  test('two numbers return their sum', () {
    expect(calc.add('1,2'), 3);
  });
}
