void main() {
  // 7.  Find the sum of all even numbers in a list.

  List<int> num = [];
  for (int i = 2; i < 61; i += 2) {
    num.add(i);
  }
  print(num); // [2,4,6,....60]

  int? even;
  for (var e in num) {
    even ??= 0;
    even += e;
  }
  print(even); // 930
}
