void main() {
  /// 2. Use try-catch to handle the error when dividing by zero.

  try {
    int result = 10 ~/ 0;
    print(result);
  } catch (e) {
    print('''Error: Cannot divide by zero. 
    Please provide a non-zero divisor.''');
  }
}
