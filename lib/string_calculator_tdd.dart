void main() {
  final calc = StringCalculator();
  print(calc.add("1,2,3")); // 6
  print(calc.add("//[***]\n1***2***3")); // 6
  print("Called count: ${calc.getCalledCount()}");
  print(calc.add("")); // 0
  print(calc.add("1")); // 1
  print(calc.add("1,5")); // 6
  print(calc.add("1\n2,3")); // 6
  print(calc.add("//;\n1;2")); // 3
}

class StringCalculator {
  int _callCount = 0;

  int add(String numbers) {
    _callCount++;

    if (numbers.isEmpty) return 0;

    String numString = numbers;
    List<String> delimiters = [',', '\n'];

    // Custom delimiter handling
    if (numbers.startsWith("//")) {
      final lines = numbers.split('\n');
      final delimiterLine = lines.first.substring(2);

      // Multiple delimiters in [ ]
      final matches = RegExp(r'\[(.*?)\]').allMatches(delimiterLine);
      if (matches.isNotEmpty) {
        delimiters = matches.map((m) => m.group(1)!).toList();
      } else {
        delimiters = [delimiterLine];
      }

      numString = lines[1];
    }

    // Split with regex of delimiters
    final pattern = delimiters.map(RegExp.escape).join('|');
    final parts = numString.split(RegExp(pattern)).where((e) => e.isNotEmpty);

    final nums = parts.map(int.parse).toList();

    // Check negatives
    final negatives = nums.where((n) => n < 0).toList();
    if (negatives.isNotEmpty) {
      throw Exception("Negatives not allowed: ${negatives.join(',')}");
    }

    // Ignore > 1000
    return nums.where((n) => n <= 1000).fold(0, (a, b) => a + b);
  }

  int getCalledCount() => _callCount;
}
