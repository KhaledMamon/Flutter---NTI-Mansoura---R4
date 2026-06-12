void main() {
  // 2. Explain the difference between "var" and "dynamic"
  var v = "Var";
  v = "vvvar";
  // v=55;  // error

  dynamic d = "Dynamic";
  d = "ddddynamic";
  d = 55;

  print("var: $v");
  print("dynamic $d");

  print('var & dynamic: can change value');
  print("var: can't change dataType BUT dynamic: can change dataType");
}
