import 'dart:io';
import 'dart:math';

void main() {
  // 6. Calculate BMI (Body Mass Index) using switch case.

  print("Enter your weight in kg:");
  final double? weight = double.tryParse(stdin.readLineSync()!);
  print("Enter your height in cm:");
  final double? height = double.tryParse(stdin.readLineSync()!);
  double bmi = weight! / pow(height! / 100, 2);

  switch (bmi) {
    case > 15 && <= 19:
      print("Underweight");
      break;
    case > 19 && <= 22:
      print("Normal weight");
      break;
    case > 22 && <= 25:
      print("Overweight");
      break;
    default:
      print("Obese");
  }
}
