import 'dart:io';

void main() {
  // Empty list to store integers
  List<int> numbers = [];

  // Take 6 inputs from user
  for (int i = 0; i < 6; i++) {
    stdout.write("Enter integer ${i + 1}: ");
    int? num = int.tryParse(stdin.readLineSync()!);

    if (num != null) {
      numbers.add(num);
    } else {
      print("Invalid input! Please enter a valid integer.");
      i--; // repeat same step
    }
  }

  // 1. Find sum of odd numbers
  int oddSum = 0;
  for (var n in numbers) {
    if (n % 2 != 0) {
      oddSum += n;
    }
  }

  // 2. Find smallest number
  int smallest = numbers.reduce((a, b) => a < b ? a : b);

  // Print results
  print("\nNumbers entered: $numbers");
  print("Sum of odd numbers: $oddSum");
  print("Smallest number: $smallest");
}
