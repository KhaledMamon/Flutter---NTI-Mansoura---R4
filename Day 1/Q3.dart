void main() {
  // 3.  Explain the similarities and differences between "final" and "const"

  const int val = 10;
  // val = 20;        // error
  // const double pi; // error
  // pi = 3.14;       // error

  final double time;
  time = 4.0;
  // time = 5.0;     // error

  print("""
  const = $val
  final = $time
  
  Similarities:
  - const & final can be initialized only once.
  
  Differences: 
  - final: variables can be initialized at runtime.
  - const: variables must be initialized at compile time.""");

}
