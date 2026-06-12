
void main() {
// 8.  Find the sum of the first 5 natural numbers.

  List<int> num = [1,2,3,4,5];
  print(num);

  int n = 0;
  for (var i in num) {
    n += i;
  }
  print(n); // 15
}
